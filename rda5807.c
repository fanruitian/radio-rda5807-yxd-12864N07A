//
// RDA5807FP + STC8G1K08A + WS2812B 联合控制测试 (20MHz 按键功能版)
//
#include "rda5807.h"
#include "STC\STC8H.H"
#include <intrins.h>

#pragma ot(0) // 禁用编译器优化，保护 WS2812B 时序

#define DevAddrW 0x22 
#define FM_MIN   870  // 最低频率 87.0 MHz (放大10倍存储)
#define FM_MAX   1080 // 最高频率 108.0 MHz

typedef unsigned char uint8;
typedef unsigned short int uint16;

sbit WS2812_PIN = P1^1; 

// 按键引脚定义
sbit KEY_VOL_UP   = P1^3;
sbit KEY_VOL_DOWN = P1^2;
sbit KEY_FREQ_UP  = P1^7;
sbit KEY_FREQ_DN  = P1^6;
sbit KEY_POWER  = P5^4;



uint8 current_volume = 10;  // 当前音量 (0-15)
uint16 current_freq  = 986; // 当前频率 (默认 98.6 MHz)

// ----------------- 基础 I2C 驱动 -----------------
void Wait() { while (!(I2CMSST & 0x40)); I2CMSST &= ~0x40; }
void Start() { I2CMSCR = 0x01; Wait(); }
void SendData(char dat) { I2CTXD = dat; I2CMSCR = 0x02; Wait(); }
void RecvACK() { I2CMSCR = 0x03; Wait(); }
void Stop(void) { I2CMSCR = 0x06; Wait(); }

// 接收一个字节 (硬件I2C master receive)
unsigned char RecvData() {
    I2CMSCR = 0x04;
    Wait();
    return I2CRXD;
}

// 发送 ACK/NACK：SendACK(0)=ACK, SendACK(1)=NACK
void SendACK(bit nack) {
    I2CMSST = nack ? 0x01 : 0x00;
    I2CMSCR = 0x05;
    Wait();
}

// ----------------- 延时函数 (@20MHz) -----------------
void Delay50us(void) { unsigned char i = 125; while (--i); }
void Delay1ms(void) { unsigned char i, j; i = 26; j = 247; do { while (--j); } while (--i); }
void Delay(uint16 n) { uint16 i; for (i = 0; i < n; i++) Delay1ms(); }

// ----------------- RDA5807 驱动 -----------------
void RDA5807N_SendRegData(uint8 addrw, uint8 RegAddr, uint8 DATH, uint8 DATL)
{
    Start(); SendData(addrw); RecvACK();
    SendData(RegAddr); RecvACK();
    SendData(DATH); RecvACK();
    SendData(DATL); RecvACK();
    Stop(); 
}

void RDA5807N_PowerOn(void)
{
    RDA5807N_SendRegData(DevAddrW, 0x02, 0xD0, 0x01); 
    Delay(70);
    RDA5807N_SendRegData(DevAddrW, 0x04, 0x00, 0x10); // GPIO15 设为普通输出
    Delay(70);
    RDA5807N_SendRegData(DevAddrW, 0x05, 0x88, (0x80 | current_volume)); 
}

// 设置频率函数
void RDA5807_SetFreq(uint16 freq_10x)
{
    uint16 tune = (freq_10x * 4) - 8750; // 核心计算公式
    uint8 datH = 0x40 | (tune >> 8);     // 0x40 包含 XOSC=1
    uint8 datL = tune & 0xFF;
    RDA5807N_SendRegData(DevAddrW, 0x03, datH, datL);
}

// 设置音量函数
void RDA5807_SetVolume(uint8 vol)
{
    if(vol > 15) vol = 15;
    // 寄存器 0x05: 0x88 为固定配置高位，低4位为音量
    RDA5807N_SendRegData(DevAddrW, 0x05, 0x88, (0x80 | vol)); 
}

void RDA5807N_SeekUp(void) //向上搜索
{
    RDA5807N_SendRegData(DevAddrW,0x02,0xD3,0x01);
}

void RDA5807N_SeekDown(void) //向下搜索
{
    RDA5807N_SendRegData(DevAddrW,0x02,0xD3-2,0x01);
}

// ----------------- WS2812B 驱动 (@20MHz) -----------------
void WS2812_SendByte(unsigned char dat)
{
    unsigned char j;
    for (j = 0; j < 8; j++)
    {
        if (dat & 0x80) 
        {
            WS2812_PIN = 1;
            _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
            _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
            WS2812_PIN = 0;
            _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
            _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
        }
        else 
        {
            WS2812_PIN = 1;
            _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
            WS2812_PIN = 0;
            _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
            _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
        }
        dat <<= 1;
    }
}

void WS2812_SetRGB(unsigned char r, unsigned char g, unsigned char b)
{
    WS2812_PIN = 0; Delay50us();
    WS2812_SendByte(g); WS2812_SendByte(r); WS2812_SendByte(b);
}

// ----------------- 按键扫描 (非阻塞) -----------------
void Key_Scan()
{
    // 快速去抖动：检测按下后延时 5ms 再次确认
    if (KEY_VOL_UP == 0) { Delay(5); if (KEY_VOL_UP == 0) { if(current_volume < 15) { current_volume++; RDA5807_SetVolume(current_volume); } } }
    if (KEY_VOL_DOWN == 0) { Delay(5); if (KEY_VOL_DOWN == 0) { if(current_volume > 0) { current_volume--; RDA5807_SetVolume(current_volume); } } }
    
    if (KEY_FREQ_UP == 0) { Delay(5); if (KEY_FREQ_UP == 0)  RDA5807N_SeekUp();  }
    if (KEY_FREQ_DN == 0) { Delay(5); if (KEY_FREQ_DN == 0)  RDA5807N_SeekDown(); }
}


#define DevAddrR 0x23 // 读地址 (0x22 | 0x01)

// 读取 16 位寄存器数据
unsigned int RDA5807N_ReadRegData(unsigned char RegAddr) {
    unsigned char datH, datL;
    unsigned int result;

    Start();
    SendData(DevAddrW); RecvACK(); // 1. 写模式，发送设备地址 0x22
    SendData(RegAddr);  RecvACK(); // 2. 发送要读取的寄存器地址

    Start();                       // 3. 重新发送 Start 信号 (Repeated Start)
    SendData(DevAddrR); RecvACK(); // 4. 切换为读模式，发送设备地址 0x23

    datH = RecvData(); SendACK(0); // 5. 读取高字节，发送 ACK
    datL = RecvData(); SendACK(1); // 6. 读取低字节，发送 NACK (表示读取结束)
    Stop();

    result = ((unsigned int)datH << 8) | datL; // 组合成 16 位数据
    return result;
}

// 获取当前频率 (返回放大10倍的整数，例如 986 代表 98.6 MHz)
unsigned int RDA5807_GetFreq(void) {
    unsigned int reg0A_val;
    unsigned int channel;
    unsigned int freq_10x;

    reg0A_val = RDA5807N_ReadRegData(0x0A); // 读取状态寄存器 0x0A
    channel = reg0A_val & 0x03FF;           // 提取低 10 位的 CHAN 值

    // 核心换算公式：频率(MHz) = 87.5 + CHAN * 0.1
    // 为了保持整数运算，放大 10 倍：freq_10x = 875 + CHAN
    freq_10x = 875 + channel; 
    
    return freq_10x; 
}

// 获取当前音量 (返回 0-15)
unsigned char RDA5807_GetVolume(void) {
    unsigned int reg05_val;
    unsigned char vol;

    reg05_val = RDA5807N_ReadRegData(0x05); // 读取音量控制寄存器 0x05
    vol = reg05_val & 0x000F;               // 提取低 4 位的 VOLUME 值

    return (unsigned char)vol;
}




void rda5807_init(void)
{
    P1M0 = 0x00; P1M1 = 0x00; // P1 设为准双向口(带内部上拉)
    P3M0 = 0x00; P3M1 = 0x00;
    P5M0 = 0x00; P5M1 = 0x00; 

    P_SW2 = 0x80; 
    I2CCFG = 0xCE; // 20MHz 下保持约 66.6kHz 波特率

    RDA5807N_PowerOn(); 
    Delay(60);
    RDA5807N_SeekUp();
    
    WS2812_SetRGB(0, 0, 0); 

    
}

// 获取信号强度 RSSI (寄存器0x0B的bit15:9, 范围 0~127)
unsigned char RDA5807_GetRSSI(void) {
    return (unsigned char)(RDA5807N_ReadRegData(0x0B) >> 9);
}

// 是否正在搜台 (0x0A的STC位: 1=调谐完成, 0=搜台中)
bit RDA5807_SeekBusy(void) {
    return (RDA5807N_ReadRegData(0x0A) & 0x8000) ? 0 : 1;
}

// ----------------- WS2812 炫彩灯效 (亮度上限50%) -----------------
static unsigned char fx_hue = 0, fx_breath = 0;

// HSV转RGB输出: hue 0~255 (彩虹6段), val 0~255 (呼吸明暗)
static void WS2812_HSV(unsigned char hue, unsigned char val)
{
    unsigned char sec = hue / 43;
    unsigned char t   = hue % 43;
    unsigned int  x   = ((unsigned int)t * 256) / 43;  // 0~255 渐变
    unsigned char r, g, b;

    switch (sec) {
    case 0: r = 255;       g = x;         b = 0;   break; // 红->黄
    case 1: r = 255 - x;   g = 255;       b = 0;   break; // 黄->绿
    case 2: r = 0;         g = 255;       b = x;   break; // 绿->青
    case 3: r = 0;         g = 255 - x;   b = 255; break; // 青->蓝
    case 4: r = x;         g = 0;         b = 255; break; // 蓝->紫
    default: r = 255;      g = 0;         b = 255 - x; break; // 紫->红
    }
    // val*50%亮度: 255*255/512 ≈ 127, 不会超全亮的一半
    WS2812_SetRGB((unsigned char)(((unsigned int)r * val) >> 9),
                  (unsigned char)(((unsigned int)g * val) >> 9),
                  (unsigned char)(((unsigned int)b * val) >> 9));
}

// 灯效: 主循环每100ms调用一次
// seeking=1: 搜台中, 快速彩虹旋转(固定50%亮度)
// seeking=0: 正常播放, 慢速彩虹循环 + 呼吸明暗
void WS2812_Effect(bit seeking)
{
    unsigned char val;

    if (seeking) {
        fx_hue += 40;                       // 快速转彩
        val = 255;
    } else {
        fx_hue += 3;                        // 慢速转彩, 全周期约8.5s
        fx_breath += 2;                     // 呼吸周期约6.4s
        if (fx_breath < 128) val = fx_breath << 1;
        else                 val = (255 - fx_breath) << 1;
    }
    WS2812_HSV(fx_hue, val);
}