//
// 按键扫描模块 (音量+/-, 搜台+/-, 开关机)
// 引脚: 音量+ P1.3, 音量- P1.2, 搜台+ P1.7, 搜台- P1.6, 开关机 P5.4
// 低电平有效, 内部上拉使能
//
#include "keys.h"
#include "STC\STC8H.H"
#include "rda5807.h"    // Delay()

sbit KEY_VOL_UP   = P1^3;
sbit KEY_VOL_DOWN = P1^2;
sbit KEY_FREQ_UP  = P1^7;
sbit KEY_FREQ_DN  = P1^6;
sbit KEY_POWER    = P5^4;

static bit power_wait_release = 0; // 电源键按住只触发一次

// 按键IO初始化: 使能内部上拉 (低电平有效)
// P1.2/P1.3/P1.6/P1.7 -> P1PU, P5.4 -> P5PU (扩展SFR, 需 EAXFR=1)
void Keys_Init(void)
{
    P_SW2 |= 0x80;                      // 允许访问扩展SFR区
    P1PU   = 0xCC;                      // P1.2 P1.3 P1.6 P1.7 上拉
    P5PU   = 0x10;                      // P5.4 上拉
}

// 非阻塞扫描, 返回按键事件码 (低电平有效, 5ms去抖)
unsigned char Key_Scan(void)
{
    unsigned char ev = KEY_EVT_NONE;

    if (KEY_VOL_UP == 0) {
        Delay(5);
        if (KEY_VOL_UP == 0) ev = KEY_EVT_VOL_UP;
    } else if (KEY_VOL_DOWN == 0) {
        Delay(5);
        if (KEY_VOL_DOWN == 0) ev = KEY_EVT_VOL_DOWN;
    } else if (KEY_FREQ_UP == 0) {
        Delay(5);
        if (KEY_FREQ_UP == 0) ev = KEY_EVT_SEEK_UP;
    } else if (KEY_FREQ_DN == 0) {
        Delay(5);
        if (KEY_FREQ_DN == 0) ev = KEY_EVT_SEEK_DN;
    } else if (KEY_POWER == 0) {
        if (power_wait_release == 0) {
            Delay(5);
            if (KEY_POWER == 0) {
                ev = KEY_EVT_POWER;
                power_wait_release = 1; // 按住不连发
            }
        }
    } else {
        power_wait_release = 0; // 已释放, 允许下次触发
    }
    return ev;
}
