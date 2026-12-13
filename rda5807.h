#ifndef _RAD5807_H_
#define _RDA5807_H_

void rda5807_init(unsigned int freq_10x, unsigned char vol); // GPIO/I2C/上电/调谐
void RDA5807N_PowerOn(void);        // 芯片上电(重新开机用)
void RDA5807_Standby(void);         // 待机(关机)
void RDA5807N_SeekUp(void);         //向上搜索
void RDA5807N_SeekDown(void);       //向下搜索
void RDA5807_SetFreq(unsigned int freq_10x);    // 760~1080 = 76.0~108.0MHz
void RDA5807_SetVolume(unsigned char vol);      // 0~15

unsigned int RDA5807_GetFreq(void);
unsigned char RDA5807_GetVolume(void);
unsigned char RDA5807_GetRSSI(void);  // 信号强度 0~127
bit RDA5807_SeekBusy(void);           // 1=正在搜台

void Delay(unsigned int ms);  // 毫秒延时 (@20MHz)

#endif
