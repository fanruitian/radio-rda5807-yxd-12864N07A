//
// IAP EEPROM 掉电保存模块 (STC8G1K08A, 512字节/扇区, 使用扇区0)
// 保存: 频率(x10) + 音量, 开机时加载
// 布局: [0]=0xA5标志 [1]=频率高8位 [2]=频率低8位 [3]=音量 [4]=校验和
//
#include "eeprom.h"
#include "STC\STC8H.H"
#include <intrins.h>

#define EE_ADDR   0x0000  // EEPROM起始地址
#define EE_MAGIC  0xA5
#define EE_CLKMHZ 20      // 主频MHz, 写入IAP_TPS

// 退出IAP模式
static void IapIdle(void)
{
    IAP_CMD   = 0;
    IAP_CONTR = 0;
    IAP_ADDRH = 0xFF;
    IAP_ADDRL = 0xFF;
}

// 读一个字节
static unsigned char IapRead(unsigned int addr)
{
    unsigned char dat;

    IAP_TPS   = EE_CLKMHZ;
    IAP_CONTR = 0x80;
    IAP_CMD   = 1;
    IAP_ADDRH = (unsigned char)(addr >> 8);
    IAP_ADDRL = (unsigned char)addr;
    IAP_TRIG  = 0x5A;
    IAP_TRIG  = 0xA5;
    _nop_(); _nop_();
    dat = IAP_DATA;
    IapIdle();
    return dat;
}

// 写一个字节
static void IapWrite(unsigned int addr, unsigned char dat)
{
    IAP_TPS   = EE_CLKMHZ;
    IAP_CONTR = 0x80;
    IAP_CMD   = 2;
    IAP_ADDRH = (unsigned char)(addr >> 8);
    IAP_ADDRL = (unsigned char)addr;
    IAP_DATA  = dat;
    IAP_TRIG  = 0x5A;
    IAP_TRIG  = 0xA5;
    _nop_(); _nop_();
    IapIdle();
}

// 擦除一个扇区(512字节, 写前必须擦除)
static void IapErase(unsigned int addr)
{
    IAP_TPS   = EE_CLKMHZ;
    IAP_CONTR = 0x80;
    IAP_CMD   = 3;
    IAP_ADDRH = (unsigned char)(addr >> 8);
    IAP_ADDRL = (unsigned char)addr;
    IAP_TRIG  = 0x5A;
    IAP_TRIG  = 0xA5;
    _nop_(); _nop_();
    IapIdle();
}

// 读取保存的频率/音量, 校验失败返回0 (freq/vol保持默认值)
bit EEPROM_Load(unsigned int *freq, unsigned char *vol)
{
    unsigned char f1, f2, v, sum;

    if (IapRead(EE_ADDR + 0) != EE_MAGIC) return 0;

    f1  = IapRead(EE_ADDR + 1);
    f2  = IapRead(EE_ADDR + 2);
    v   = IapRead(EE_ADDR + 3);
    sum = IapRead(EE_ADDR + 4);

    if ((unsigned char)(f1 + f2 + v) != sum) return 0;

    *freq = ((unsigned int)f1 << 8) | f2;
    *vol  = v;
    return 1;
}

// 保存频率/音量 (耗时约几十ms, 擦除+4字节写入)
void EEPROM_Save(unsigned int freq, unsigned char vol)
{
    IapErase(EE_ADDR);
    IapWrite(EE_ADDR + 0, EE_MAGIC);
    IapWrite(EE_ADDR + 1, (unsigned char)(freq >> 8));
    IapWrite(EE_ADDR + 2, (unsigned char)freq);
    IapWrite(EE_ADDR + 3, vol);
    IapWrite(EE_ADDR + 4, (unsigned char)((unsigned char)(freq >> 8) + (unsigned char)freq + vol));
}
