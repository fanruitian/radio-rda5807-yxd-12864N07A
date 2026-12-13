//
// RDA5807FP FM收音机驱动 (硬件I2C, @20MHz)
//
#include "rda5807.h"
#include "STC\STC8H.H"
#include <intrins.h>

#pragma ot(0) // 禁用编译器优化，保证延时函数精度

#define DevAddrW 0x22

typedef unsigned char uint8;
typedef unsigned short int uint16;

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
}

// 待机(关机): 关闭芯片
void RDA5807_Standby(void)
{
    RDA5807N_SendRegData(DevAddrW, 0x02, 0x00, 0x00);
}

// 设置频率函数 (freq_10x: 760~1080, 即76.0~108.0MHz)
// 寄存器0x03: CHAN[15:6]=频道号, bit4=TUNE启动调谐, bit3:2=BAND(10: 76.0起), bit1:0=SPACE(00: 100kHz)
void RDA5807_SetFreq(uint16 freq_10x)
{
    uint16 chan;
    uint16 reg;

    if (freq_10x < 760)  freq_10x = 760;
    if (freq_10x > 1080) freq_10x = 1080;
    chan = freq_10x - 760;
    reg  = ((chan & 0x03FF) << 6) | 0x0018; // CHAN<<6 | TUNE(bit4)=1 | BAND=10(76-108M), SPACE=00(100kHz)
    RDA5807N_SendRegData(DevAddrW, 0x03, (uint8)(reg >> 8), (uint8)reg);
}

// 设置音量函数 (vol: 0~15)
void RDA5807_SetVolume(uint8 vol)
{
    if (vol > 15) vol = 15;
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

    // 核心换算公式：频率(MHz) = 76.0 + CHAN * 0.1 (BAND=10起点76.0MHz)
    // 为了保持整数运算，放大 10 倍：freq_10x = 760 + CHAN
    freq_10x = 760 + channel;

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

// 获取信号强度 RSSI (寄存器0x0B的bit15:9, 范围 0~127)
unsigned char RDA5807_GetRSSI(void) {
    return (unsigned char)(RDA5807N_ReadRegData(0x0B) >> 9);
}

// 是否正在搜台 (0x0A的STC位: 1=调谐完成, 0=搜台中)
bit RDA5807_SeekBusy(void) {
    return (RDA5807N_ReadRegData(0x0A) & 0x8000) ? 0 : 1;
}

// 初始化: GPIO/I2C配置 + 上电 + 调谐到指定频率音量 (开机不再自动搜台)
void rda5807_init(uint16 freq_10x, uint8 vol)
{
    P1M0 = 0x00; P1M1 = 0x00; // P1 设为准双向口(带内部上拉)
    P3M0 = 0x00; P3M1 = 0x00;
    P5M0 = 0x00; P5M1 = 0x00;

    P_SW2 = 0x80;
    I2CCFG = 0xCE; // 20MHz 下保持约 66.6kHz 波特率

    RDA5807N_PowerOn();
    Delay(60);
    RDA5807_SetFreq(freq_10x);
    RDA5807_SetVolume(vol);
}
