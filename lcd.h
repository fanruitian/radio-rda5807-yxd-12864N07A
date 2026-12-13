#ifndef _LCD_H_
#define _LCD_H_
void Display_Chars(unsigned char x,y,unsigned char *ch,bit b);
void LCD_GPIO_Init(void);
void ST7567_Init(void);
void LCD_Clear(); 
#endif
