#include <stc8h.h>
#include <intrins.h>
#include "font16.h"
#include "lcd.h"
#define uchar unsigned char
#define uint unsigned int

/*---------------- 8x16 ASCII 字库 (0x20 ~ 0x7A) ----------------*/
// 索引计算方式: index = char - 0x20
// 例如: '0' (0x30) -> index 16; 'A' (0x41) -> index 33; 'a' (0x61) -> index 65
// 替换掉你 Font8x16 数组的前两个元素
/* 
 * ASCII 8x16 Font Library 
 * Range: 0x20 (Space) to 0x7A (z)
 * Total chars: 91
 * Index calculation: index = char - 0x20
 */
/*---------------- 引脚定义 ----------------*/
sbit LCD_CS  = P1^0;   
sbit LCD_RST = P3^7;   
sbit LCD_DC  = P3^6;   
sbit LCD_SDA = P3^4;   
sbit LCD_SCL = P3^2;   

/*---------------- 延时函数 ----------------*/
void delay_us(uint t) {
    while(t--) {
        _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
        _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
    }
}

void delay_ms(uint ms) {
    uint i;
    for(i = 0; i < ms; i++)
        delay_us(1000);
}

/*---------------- SPI 底层（每次翻转都加 nop）----------------*/
void ST7567_WriteByte(uchar dat) {
    uchar i;
    for(i = 0; i < 8; i++) {
        LCD_SCL = 0;
        if(dat & 0x80) LCD_SDA = 1;
        else           LCD_SDA = 0;
        dat <<= 1;
        _nop_(); _nop_(); _nop_(); _nop_();
        LCD_SCL = 1;
        _nop_(); _nop_(); _nop_(); _nop_();
    }
    LCD_SCL = 0;
    delay_us(10);  // 字节间短延时
}

/* DC=0 写命令, DC=1 写数据, CS 全程保持低！ */
void ST7567_WriteCmd(uchar cmd) {
    LCD_DC = 0;
    ST7567_WriteByte(cmd);
}

void ST7567_WriteData(uchar dat) {
    LCD_DC = 1;
    ST7567_WriteByte(dat);
}

/*---------------- GPIO 配置（推挽输出）----------------*/
void LCD_GPIO_Init(void) {
    // P1.0(CS), P3.7(RST), P3.6(DC), P3.4(SDA), P3.2(SCL) → 推挽输出
    P1M0 |= 0x01;  P1M1 &= ~0x01;   // P1.0 推挽
    P3M0 |= 0xD4;  P3M1 &= ~0xD4;   // P3.7, P3.6, P3.4, P3.2 推挽
    // (0x80 | 0x40 | 0x10 | 0x04 = 0xD4)
    
    LCD_CS  = 1;
    LCD_SCL = 0;
    LCD_SDA = 1;
    LCD_DC  = 1;
    LCD_RST = 1;
}

/*---------------- 初始化（参考已验证序列）----------------*/
void ST7567_Init(void) {
    // 1. 硬件复位
    LCD_CS = 1;
    LCD_RST = 0;
    delay_ms(20);
    LCD_RST = 1;
    delay_ms(20);
    
    // 2. CS 拉低，后续不再抬起（关键！）
    LCD_CS = 0;
    
    // 3. 软件复位
    ST7567_WriteCmd(0xE2);
    delay_ms(10);
    
    // 4. 基本功能设置
    ST7567_WriteCmd(0xAE);   // 显示关闭
    ST7567_WriteCmd(0xA2);   // 1/9 偏压
    ST7567_WriteCmd(0xA1);   // ADC 正常方向
    ST7567_WriteCmd(0xC0);   // COM 反向扫描
    ST7567_WriteCmd(0xA4);   // 正常显示（非全亮/全灭）
    ST7567_WriteCmd(0xA6);   // 非反显（正显）
    
    // 5. ★ V0 电阻设置（之前缺少的！）
    ST7567_WriteCmd(0x24);
    
    // 6. 对比度
    ST7567_WriteCmd(0x81);
    ST7567_WriteCmd(0x25);   // 对比度值，可微调 0x10~0x3F
    
    // 7. ★ 升压泵比率设置（之前缺少的！）
    ST7567_WriteCmd(0xF8);
    ST7567_WriteCmd(0x00);   // 4x 泵（参考用 0x00，也可试 0x01=5x, 0x02=6x）
    
    // 8. ★★ 分步开启电源（之前一步到位是错的！）
    ST7567_WriteCmd(0x2C);   // Step1: Booster on
    delay_us(22);
    ST7567_WriteCmd(0x2E);   // Step2: Regulator on
    delay_us(22);
    ST7567_WriteCmd(0x2F);   // Step3: Follower on
    delay_ms(5);
    
    // 9. 设置显示起始行 & 开启显示
    ST7567_WriteCmd(0x40);   // 起始行 = 0
    ST7567_WriteCmd(0xAF);   // 显示开启
}
/******************** 设置显示位置 ********************/
void LCD_SetPosition(unsigned char x, unsigned char y) {
    ST7567_WriteCmd(0xB0 | y);      // 设置页地址
    ST7567_WriteCmd((0x10 | (x >> 4))); // 设置列地址高4位
    ST7567_WriteCmd((x & 0x0F)+4);      // 设置列地址低4位
}
/******************** 显示字符调用font文件的函数 ********************/
//x横坐标，y页地址=纵坐标除以8，注意每个字符高度占用16bit=2page，最多完整显示4page，y不是座标！
//如果用font文件，那么只能完美显示4行y=0-1，2-3，4-5，6-7page.bit 这个参数是反显一个像素，没有用st7567的命令而是用像素取反运算
void Display_Char(unsigned char x, unsigned char y, unsigned char ch_index,bit b) {
    unsigned char i;
    LCD_SetPosition(x, y);
    ch_index= ch_index-32;
	 for(i=0;i<8;i++)
			{
				if(b)
					ST7567_WriteData(~F8X16[ch_index*16+i]);
  else
					ST7567_WriteData(F8X16[ch_index*16+i]);
			}//P8x16上半部分显示
  LCD_SetPosition(x,y+1);
	for(i=0;i<8;i++)
			{
				if(b)
					ST7567_WriteData(~F8X16[ch_index*16+i+8]);
	else
					ST7567_WriteData(F8X16[ch_index*16+i+8]);
}//P8x16下半部分显示
}

/******************** 显示字符串调用font文件的函数 ********************/
/*函数名称：Display_Chars
功能：Lcd显示字符串
输入：x坐标，y坐标其实是8y行，因为每Page占用8行，字符串，b反显
输出：无
备注：x<=128，y<=64
*********************************/
void Display_Chars(unsigned char x,y,unsigned char *ch,bit b)
{
 while(*ch!='\0')
 {
  if(x>120){x=0;y+=2;}//如果x在最右边，则回到左边且下移1页=8行
	Display_Char(x,y,*ch++,b);
  x+=8;
 }
}

/******************** lcd显示清屏 ********************/
void LCD_Clear() {
   unsigned char x,y;
	 for(y=0;y<8;y++)
			{
				 ST7567_WriteCmd(0xb0+y);//页地址
				 ST7567_WriteCmd(0x00+4);//低地址
				 ST7567_WriteCmd(0x10);//高地址
				for(x=0;x<128;x++)
					ST7567_WriteData(0x00);
			}
	}

