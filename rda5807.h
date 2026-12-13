#ifndef _RAD5807_H_
#define _RDA5807_H_

void RDA5807N_SeekUp(void); //向上搜索
void RDA5807N_SeekDown(void); //向下搜索
void rda5807_init(void);

unsigned int RDA5807_GetFreq(void);
unsigned char RDA5807_GetVolume(void);
unsigned char RDA5807_GetRSSI(void);  // 信号强度 0~127
bit RDA5807_SeekBusy(void);           // 1=正在搜台

void Key_Scan(void);          // 按键扫描(音量+/-, 搜台)
void Delay(unsigned int ms);  // 毫秒延时 (@20MHz)

void WS2812_Effect(bit seeking); // 炫彩灯效, 主循环每100ms调用一次

#endif