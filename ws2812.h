#ifndef _WS2812_H_
#define _WS2812_H_

void WS2812_SetRGB(unsigned char r, unsigned char g, unsigned char b); // 直接设置颜色
void WS2812_Off(void);           // 熄灭
void WS2812_Effect(bit seeking); // 炫彩灯效, 主循环每100ms调用一次

#endif
