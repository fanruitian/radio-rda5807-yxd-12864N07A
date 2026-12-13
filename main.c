// FM收音机整合: STC8G + RDA5807 + ST7567 128x64 LCD + WS2812
// 屏幕显示: 第1行 频率 (如 " 98.6MHz")
//           第2行 音量 (如 "VOL:10/15")
//           第3行 信号 (如 "SIG:087 *******")
// WS2812  : 50%亮度炫彩灯效(呼吸彩虹), 搜台时快速旋转
#include "rda5807.h"
#include "lcd.h"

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

    LCD_GPIO_Init();
    ST7567_Init();
    LCD_Clear();

    rda5807_init();   // 收音机上电+自动搜台

    while (1)
    {
        Key_Scan();                   // 按键: 音量+/-, 搜台

        freq = RDA5807_GetFreq();     // 读寄存器0x0A
        vol  = RDA5807_GetVolume();   // 读寄存器0x05
        rssi = RDA5807_GetRSSI();     // 读寄存器0x0B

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

        Delay(100);                   // 100ms轮询一次
    }
}
