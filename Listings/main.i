
#line 1 "main.c" /0
 
 
 
 
 
 
 
  
#line 1 "rda5807.h" /0
 
 
 
 void rda5807_init(unsigned int freq_10x, unsigned char vol);  
 void RDA5807N_PowerOn(void);         
 void RDA5807_Standby(void);          
 void RDA5807N_SeekUp(void);          
 void RDA5807N_SeekDown(void);        
 void RDA5807_SetFreq(unsigned int freq_10x);     
 void RDA5807_SetVolume(unsigned char vol);       
 
 unsigned int RDA5807_GetFreq(void);
 unsigned char RDA5807_GetVolume(void);
 unsigned char RDA5807_GetRSSI(void);   
 bit RDA5807_SeekBusy(void);            
 
 void Delay(unsigned int ms);   
 
 
#line 8 "main.c" /0
 
  
#line 1 "lcd.h" /0
 
 
 void Display_Chars(unsigned char x,y,unsigned char *ch,bit b);
 void LCD_GPIO_Init(void);
 void ST7567_Init(void);
 void LCD_Clear(); 
 
#line 9 "main.c" /0
 
  
#line 1 "keys.h" /0
 
 
 
 
 
 
 
 
 
 
 
 void Keys_Init(void);          
 unsigned char Key_Scan(void);  
 
 
#line 10 "main.c" /0
 
  
#line 1 "ws2812.h" /0
 
 
 
 void WS2812_SetRGB(unsigned char r, unsigned char g, unsigned char b);  
 void WS2812_Off(void);            
 void WS2812_Effect(bit seeking);  
 
 
#line 11 "main.c" /0
 
  
#line 1 "eeprom.h" /0
 
 
 
 bit EEPROM_Load(unsigned int *freq, unsigned char *vol);        
 void EEPROM_Save(unsigned int freq, unsigned char vol);         
 
 
#line 12 "main.c" /0
 
 
 
 
 
 
 static void Splash(void)
 {
 LCD_Clear();
 Display_Chars(32, 2, "FM RADIO", 0);
 }
 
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
 unsigned char power    = 0;      
 unsigned char save_cnt = 0;      
 unsigned int  saved_freq;
 unsigned char saved_vol;
 unsigned char ev;
 
 LCD_GPIO_Init();
 ST7567_Init();
 Keys_Init();                     
 Splash();                        
 Delay(600);
 LCD_Clear();
 
 
 freq = 986;
 vol  = 10;
 EEPROM_Load(&freq, &vol);
 if (vol > 15) vol = 10;
 if (freq < 760 || freq > 1080) freq = 986;
 saved_freq = freq;
 saved_vol  = vol;
 
 rda5807_init(freq, vol);         
 
 power = 1;                       
 
 while (1)
 {
 ev = Key_Scan();
 
 if (power)                   
 {
 switch (ev)
 {
 case 1:   if (vol < 15) { vol++; RDA5807_SetVolume(vol); } break;
 case 2: if (vol > 0)  { vol--; RDA5807_SetVolume(vol); } break;
 case 3:  RDA5807N_SeekUp();   break;
 case 4:  RDA5807N_SeekDown(); break;
 case 5:     
 if (freq != saved_freq || vol != saved_vol)
 {
 EEPROM_Save(freq, vol);
 saved_freq = freq; saved_vol = vol;
 }
 RDA5807_Standby();
 WS2812_Off();
 LCD_Clear();
 last_freq = 0xFFFF; last_vol = 0xFF; last_rssi = 0xFF;
 power = 0;
 break;
 default: break;
 }
 
 if (power)               
 {
 freq = RDA5807_GetFreq();      
 vol  = RDA5807_GetVolume();    
 rssi = RDA5807_GetRSSI();      
 
 
 if (freq < 760 || freq > 1080) freq = saved_freq;
 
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
 
 
 if (freq != saved_freq || vol != saved_vol)
 {
 if (++save_cnt >= 20)
 {
 EEPROM_Save(freq, vol);
 saved_freq = freq;
 saved_vol  = vol;
 save_cnt   = 0;
 }
 }
 else save_cnt = 0;
 }
 }
 else                         
 {
 if (ev == 5)  
 {
 power = 1;
 RDA5807N_PowerOn();
 Delay(60);
 RDA5807_SetFreq(freq);
 RDA5807_SetVolume(vol);
 last_freq = 0xFFFF; last_vol = 0xFF; last_rssi = 0xFF;  
 }
 }
 
 Delay(100);                  
 }
 }
