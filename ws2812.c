//
// WS2812B 驱动 + 炫彩灯效模块 (P1.1, @20MHz)
// 时序对优化敏感, 本文件禁用编译器优化
//
#pragma ot(0)
#include "ws2812.h"
#include "STC\STC8H.H"
#include <intrins.h>

sbit WS2812_PIN = P1^1;

static unsigned char fx_hue = 0, fx_breath = 0;

// ----------------- 延时 (@20MHz) -----------------
static void Delay50us(void) { unsigned char i = 125; while (--i); }

// ----------------- 底层时序 (@20MHz) -----------------
static void WS2812_SendByte(unsigned char dat)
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

void WS2812_Off(void)
{
    WS2812_SetRGB(0, 0, 0);
    fx_hue = 0; fx_breath = 0;
}

// ----------------- 炫彩灯效 (最低亮度, 约1%) -----------------
// HSV转RGB: hue 0~255 (彩虹6段), val 0~255 (呼吸明暗)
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
    // 最低亮度: 255*255/25600 ≈ 2 (最大输出仅2/255, 暗光下微亮)
    WS2812_SetRGB((unsigned char)(((unsigned int)r * val) / 25600),
                  (unsigned char)(((unsigned int)g * val) / 25600),
                  (unsigned char)(((unsigned int)b * val) / 25600));
}

// 灯效: 主循环每100ms调用一次
// seeking=1: 搜台中, 快速彩虹旋转(固定最低亮度)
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
