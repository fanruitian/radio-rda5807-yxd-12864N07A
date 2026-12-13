// FM收音机: STC8G + RDA5807 + ST7567 128x64 LCD + WS2812
// 屏幕显示: 第1行 频率 (如 " 98.6MHz")
//           第2行 音量 (如 "VOL:10/15")
//           第3行 信号 (如 "SIG:087 *******")
// 按键    : 音量+/-, 搜台+/-, P5.4 开关机(按住只触发一次)
// EEPROM  : IAP保存频率/音量, 开机加载; 关机立即保存, 运行中变化2秒后自动保存
// WS2812  : 最低亮度炫彩灯效(呼吸彩虹), 搜台时快速旋转
#include "rda5807.h"
#include "lcd.h"
#include "keys.h"
#include "ws2812.h"
#include "eeprom.h"

#define FREQ_DEFAULT 986  // 默认频率 98.6MHz
#define VOL_DEFAULT  10

// 开机画面
static void Splash(void)
{
    LCD_Clear();
    Display_Chars(32, 2, "FM RADIO", 0);
}

void main()
{
    unsigned int  freq;             // 频率x10: 875~1080 (87.5~108.0MHz)
    unsigned char vol;              // 音量 0~15
    unsigned char rssi;             // 信号强度 0~127
    unsigned char n, i;
    unsigned int  last_freq = 0xFFFF; // 上次显示值(变化才刷新, 避免闪烁)
    unsigned char last_vol  = 0xFF;
    unsigned char last_rssi = 0xFF;
    unsigned char buf[17];
    unsigned char power    = 0;     // 0=关机 1=开机
    unsigned char save_cnt = 0;     // EEPROM自动保存延时计数(单位100ms)
    unsigned int  saved_freq;
    unsigned char saved_vol;
    unsigned char ev;

    LCD_GPIO_Init();
    ST7567_Init();
    Keys_Init();                    // 按键上拉使能
    Splash();                       // 开机画面
    Delay(600);
    LCD_Clear();

    // 从EEPROM加载上次状态, 无效(首次上电)则用默认值
    freq = FREQ_DEFAULT;
    vol  = VOL_DEFAULT;
    EEPROM_Load(&freq, &vol);
    if (vol > 15) vol = VOL_DEFAULT;
    if (freq < 760 || freq > 1080) freq = FREQ_DEFAULT;
    saved_freq = freq;
    saved_vol  = vol;

    rda5807_init(freq, vol);        // 收音机上电, 直接调谐到保存的频率

    power = 1;                      // 上电默认开机

    while (1)
    {
        ev = Key_Scan();

        if (power)                  // ============ 开机状态 ============
        {
            switch (ev)
            {
            case KEY_EVT_VOL_UP:   if (vol < 15) { vol++; RDA5807_SetVolume(vol); } break;
            case KEY_EVT_VOL_DOWN: if (vol > 0)  { vol--; RDA5807_SetVolume(vol); } break;
            case KEY_EVT_SEEK_UP:  RDA5807N_SeekUp();   break;
            case KEY_EVT_SEEK_DN:  RDA5807N_SeekDown(); break;
            case KEY_EVT_POWER:    // 关机: 保存状态后待机
                if (freq != saved_freq || vol != saved_vol)
                {
                    EEPROM_Save(freq, vol);
                    saved_freq = freq; saved_vol = vol;
                }
                RDA5807_Standby();
                WS2812_Off();
                LCD_Clear();
                last_freq = 0xFFFF; last_vol = 0xFF; last_rssi = 0xFF;
                power = 0;
                break;
            default: break;
            }

            if (power)              // 关机键按下后跳过本轮显示刷新
            {
                freq = RDA5807_GetFreq();     // 读寄存器0x0A
                vol  = RDA5807_GetVolume();   // 读寄存器0x05
                rssi = RDA5807_GetRSSI();     // 读寄存器0x0B

                // 调谐未稳定时读数无效(会得到76.0~108.0之外的值), 按未变化处理, 避免显示/保存垃圾值
                if (freq < 760 || freq > 1080) freq = saved_freq;

                if (freq != last_freq)        // 频率变化才重画
                {
                    last_freq = freq;
                    i = 0;
                    if (freq / 10 >= 100) buf[i++] = freq / 1000 + '0'; // 固定宽度
                    else                  buf[i++] = ' ';
                    buf[i++] = freq / 100 % 10 + '0';
                    buf[i++] = freq / 10 % 10 + '0';
                    buf[i++] = '.';
                    buf[i++] = freq % 10 + '0';
                    buf[i++] = 'M';
                    buf[i++] = 'H';
                    buf[i++] = 'z';
                    buf[i]   = '\0';
                    Display_Chars(0, 0, buf, 0);
                }

                if (vol != last_vol)          // 音量变化才重画
                {
                    last_vol = vol;
                    buf[0] = 'V';
                    buf[1] = 'O';
                    buf[2] = 'L';
                    buf[3] = ':';
                    buf[4] = vol / 10 + '0';
                    buf[5] = vol % 10 + '0';
                    buf[6] = '/';
                    buf[7] = '1';
                    buf[8] = '5';
                    buf[9] = '\0';
                    Display_Chars(0, 2, buf, 0);
                }

                if (rssi != last_rssi)        // 信号变化才重画
                {
                    last_rssi = rssi;
                    buf[0] = 'S';
                    buf[1] = 'I';
                    buf[2] = 'G';
                    buf[3] = ':';
                    buf[4] = rssi / 100 + '0';
                    buf[5] = rssi / 10 % 10 + '0';
                    buf[6] = rssi % 10 + '0';
                    buf[7] = ' ';
                    n = rssi / 16;            // 0~7 格信号条
                    for (i = 8; i < 16; i++) buf[i] = (i - 8 < n) ? '*' : ' ';
                    buf[16] = '\0';
                    Display_Chars(0, 4, buf, 0);
                }

                // WS2812炫彩灯效: 搜台时快速转彩, 平时呼吸彩虹
                WS2812_Effect(RDA5807_SeekBusy());

                // 频率/音量变化并稳定2秒后自动保存到EEPROM
                if (freq != saved_freq || vol != saved_vol)
                {
                    if (++save_cnt >= 20)
                    {
                        EEPROM_Save(freq, vol);
                        saved_freq = freq;
                        saved_vol  = vol;
                        save_cnt   = 0;
                    }
                }
                else save_cnt = 0;
            }
        }
        else                        // ============ 关机状态 ============
        {
            if (ev == KEY_EVT_POWER) // 开机
            {
                power = 1;
                RDA5807N_PowerOn();
                Delay(60);
                RDA5807_SetFreq(freq);
                RDA5807_SetVolume(vol);
                last_freq = 0xFFFF; last_vol = 0xFF; last_rssi = 0xFF; // 强制重画
            }
        }

        Delay(100);                 // 100ms轮询一次
    }
}
