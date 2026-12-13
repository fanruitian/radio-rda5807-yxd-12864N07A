
#line 1 "main.c" /0
 
 
 
 
 
  
#line 1 "rda5807.h" /0
 
 
 
 void RDA5807N_SeekUp(void);  
 void RDA5807N_SeekDown(void);  
 void rda5807_init(void);
 
 unsigned int RDA5807_GetFreq(void);
 unsigned char RDA5807_GetVolume(void);
 unsigned char RDA5807_GetRSSI(void);   
 bit RDA5807_SeekBusy(void);            
 
 void Key_Scan(void);           
 void Delay(unsigned int ms);   
 
 void WS2812_Effect(bit seeking);  
 
 
#line 6 "main.c" /0
 
  
#line 1 "lcd.h" /0
 
 
 void Display_Chars(unsigned char x,y,unsigned char *ch,bit b);
 void LCD_GPIO_Init(void);
 void ST7567_Init(void);
 void LCD_Clear(); 
 
#line 7 "main.c" /0
 
 
 void main()
 {
 unsigned int  freq;              
 unsigned char vol;               
 unsigned char rssi;              
 unsigned char n, i;
 unsigned int  last_freq = 0xFFFF;  
 unsigned char last_vol  = 0xFF;
 unsigned char last_rssi = 0xFF;
 unsigned char buf[17];
 
 LCD_GPIO_Init();
 ST7567_Init();
 LCD_Clear();
 
 rda5807_init();    
 
 while (1)
 {
 Key_Scan();                    
 
 freq = RDA5807_GetFreq();      
 vol  = RDA5807_GetVolume();    
 rssi = RDA5807_GetRSSI();      
 
 if (freq != last_freq)         
 {
 last_freq = freq;
 i = 0;
 if (freq / 10 >= 100) buf[i++] = freq / 1000 + '0';  
 else                  buf[i++] = ' ';
 buf[i++] = freq / 100 % 10 + '0';
 buf[i++] = freq / 10 % 10 + '0';
 buf[i++] = '.';
 buf[i++] = freq % 10 + '0';
 buf[i++] = 'M';
 buf[i++] = 'H';
 buf[i++] = 'z';
 buf[i]   = '\0';
 Display_Chars(0, 0, buf, 0);
 }
 
 if (vol != last_vol)           
 {
 last_vol = vol;
 buf[0] = 'V';
 buf[1] = 'O';
 buf[2] = 'L';
 buf[3] = ':';
 buf[4] = vol / 10 + '0';
 buf[5] = vol % 10 + '0';
 buf[6] = '/';
 buf[7] = '1';
 buf[8] = '5';
 buf[9] = '\0';
 Display_Chars(0, 2, buf, 0);
 }
 
 if (rssi != last_rssi)         
 {
 last_rssi = rssi;
 buf[0] = 'S';
 buf[1] = 'I';
 buf[2] = 'G';
 buf[3] = ':';
 buf[4] = rssi / 100 + '0';
 buf[5] = rssi / 10 % 10 + '0';
 buf[6] = rssi % 10 + '0';
 buf[7] = ' ';
 n = rssi / 16;             
 for (i = 8; i < 16; i++) buf[i] = (i - 8 < n) ? '*' : ' ';
 buf[16] = '\0';
 Display_Chars(0, 4, buf, 0);
 }
 
 
 WS2812_Effect(RDA5807_SeekBusy());
 
 Delay(100);                    
 }
 }
