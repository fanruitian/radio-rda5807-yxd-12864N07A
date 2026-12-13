#ifndef _KEYS_H_
#define _KEYS_H_

// 按键事件码 (Key_Scan返回值)
#define KEY_EVT_NONE      0
#define KEY_EVT_VOL_UP    1
#define KEY_EVT_VOL_DOWN  2
#define KEY_EVT_SEEK_UP   3
#define KEY_EVT_SEEK_DN   4
#define KEY_EVT_POWER     5  // P5.4 开关机键

void Keys_Init(void);         // 按键IO初始化: 使能内部上拉
unsigned char Key_Scan(void); // 非阻塞扫描, 主循环约100ms调用一次, 按住连发

#endif
