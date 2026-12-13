
#line 1 "user\ST7567.c" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "user\st7567.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 102 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 








  
 
 


































#line 149 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
#line 153 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
  
 
#line 158 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_reg_stc8h.h" /0
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_reg_base.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_reg_base.h" /1
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
  
  
  
  
  
  
  
  
  
  
  
 
  
  
  
 
 
#line 55 "\radio\lib\FwLib_STC8\include\fw_reg_base.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 extern void _nop_ (void);
 
 
 
 
 
  sfr P0 = 0x80;
  sbit P00 = 0x80^0;
  sbit P01 = 0x80^1;
  sbit P02 = 0x80^2;
  sbit P03 = 0x80^3;
  sbit P04 = 0x80^4;
  sbit P05 = 0x80^5;
  sbit P06 = 0x80^6;
  sbit P07 = 0x80^7;
  sfr SP = 0x81;
  sfr DPL = 0x82;
  sfr DPH = 0x83;
  sfr S4CON = 0x84;
  sfr S4BUF = 0x85;
  sfr PCON = 0x87;
 
 
  sfr TCON = 0x88;
  sbit TF1 = 0x88^7;
  sbit TR1 = 0x88^6;
  sbit TF0 = 0x88^5;
  sbit TR0 = 0x88^4;
  sbit IE1 = 0x88^3;
  sbit IT1 = 0x88^2;
  sbit IE0 = 0x88^1;
  sbit IT0 = 0x88^0;
  sfr TMOD = 0x89;
 
  sfr TL0 = 0x8A;
  sfr TL1 = 0x8B;
  sfr TH0 = 0x8C;
  sfr TH1 = 0x8D;
  sfr AUXR = 0x8E;
  sfr INTCLKO = 0x8F;
 
 
  sfr P1 = 0x90;
  sbit P10 = 0x90^0;
  sbit P11 = 0x90^1;
  sbit P12 = 0x90^2;
  sbit P13 = 0x90^3;
  sbit P14 = 0x90^4;
  sbit P15 = 0x90^5;
  sbit P16 = 0x90^6;
  sbit P17 = 0x90^7;
  sfr P1M1 = 0x91;
  sfr P1M0 = 0x92;
  sfr P0M1 = 0x93;
  sfr P0M0 = 0x94;
  sfr P2M1 = 0x95;
  sfr P2M0 = 0x96;
 
 
  sfr SCON = 0x98;
  sbit SM0 = 0x98^7;
  sbit SM1 = 0x98^6;
  sbit SM2 = 0x98^5;
  sbit REN = 0x98^4;
  sbit TB8 = 0x98^3;
  sbit RB8 = 0x98^2;
  sbit TI = 0x98^1;
  sbit RI = 0x98^0;
  sfr SBUF = 0x99;
  sfr S2CON = 0x9A;
  sfr S2BUF = 0x9B;
  sfr IRCBAND = 0x9D;
  sfr LIRTRIM = 0x9E;
  sfr IRTRIM = 0x9F;
 
 
  sfr P2 = 0xA0;
  sbit P20 = 0xA0^0;
  sbit P21 = 0xA0^1;
  sbit P22 = 0xA0^2;
  sbit P23 = 0xA0^3;
  sbit P24 = 0xA0^4;
  sbit P25 = 0xA0^5;
  sbit P26 = 0xA0^6;
  sbit P27 = 0xA0^7;
  sfr BUS_SPEED = 0xA1;
  sfr P_SW1 = 0xA2;
 
 
  sfr IE = 0xA8;
  sbit EA = 0xA8^7;
  sbit ELVD = 0xA8^6;
  sbit EADC = 0xA8^5;
  sbit ES = 0xA8^4;
  sbit ET1 = 0xA8^3;
  sbit EX1 = 0xA8^2;
  sbit ET0 = 0xA8^1;
  sbit EX0 = 0xA8^0;
  sfr SADDR = 0xA9;
  sfr WKTCL = 0xAA;
  sfr WKTCH = 0xAB;
  sfr S3CON = 0xAC;
  sfr S3BUF = 0xAD;
  sfr TA = 0xAE;
  sfr IE2 = 0xAF;
 
 
  sfr P3 = 0xB0;
  sbit P30 = 0xB0^0;
  sbit P31 = 0xB0^1;
  sbit P32 = 0xB0^2;
  sbit P33 = 0xB0^3;
  sbit P34 = 0xB0^4;
  sbit P35 = 0xB0^5;
  sbit P36 = 0xB0^6;
  sbit P37 = 0xB0^7;
  sfr P3M1 = 0xB1;
  sfr P3M0 = 0xB2;
  sfr P4M1 = 0xB3;
  sfr P4M0 = 0xB4;
  sfr IP2 = 0xB5;
  sfr IP2H = 0xB6;
  sfr IPH = 0xB7;
 
 
  sfr IP = 0xB8;
  sbit PPCA = 0xB8^7;
  sbit PLVD = 0xB8^6;
  sbit PADC = 0xB8^5;
  sbit PS = 0xB8^4;
  sbit PT1 = 0xB8^3;
  sbit PX1 = 0xB8^2;
  sbit PT0 = 0xB8^1;
  sbit PX0 = 0xB8^0;
  sfr SADEN = 0xB9;
  sfr P_SW2 = 0xBA;
  sfr ADC_CONTR = 0xBC;
  sfr ADC_RES = 0xBD;
  sfr ADC_RESL = 0xBE;
 
 
  sfr P4 = 0xC0;
  sbit P40 = 0xC0^0;
  sbit P41 = 0xC0^1;
  sbit P42 = 0xC0^2;
  sbit P43 = 0xC0^3;
  sbit P44 = 0xC0^4;
  sbit P45 = 0xC0^5;
  sbit P46 = 0xC0^6;
  sbit P47 = 0xC0^7;
  sfr WDT_CONTR = 0xC1;
  sfr IAP_DATA = 0xC2;
  sfr IAP_ADDRH = 0xC3;
  sfr IAP_ADDRL = 0xC4;
  sfr IAP_CMD = 0xC5;
  sfr IAP_TRIG = 0xC6;
  sfr IAP_CONTR = 0xC7;
 
 
  sfr P5 = 0xC8;
  sbit P50 = 0xC8^0;
  sbit P51 = 0xC8^1;
  sbit P52 = 0xC8^2;
  sbit P53 = 0xC8^3;
  sbit P54 = 0xC8^4;
  sbit P55 = 0xC8^5;
  sbit P56 = 0xC8^6;
  sbit P57 = 0xC8^7;
  sfr P5M1 = 0xC9;
  sfr P5M0 = 0xCA;
  sfr P6M1 = 0xCB;
  sfr P6M0 = 0xCC;
  sfr SPSTAT = 0xCD;
  sfr SPCTL = 0xCE;
  sfr SPDAT = 0xCF;
 
 
  sfr PSW = 0xD0;
  sbit CY = 0xD0^7;
  sbit AC = 0xD0^6;
  sbit F0 = 0xD0^5;
  sbit RS1 = 0xD0^4;
  sbit RS0 = 0xD0^3;
  sbit OV = 0xD0^2;
  sbit F1 = 0xD0^1;
  sbit P = 0xD0^0;
  sfr T4T3M = 0xD1;
  sfr T4H = 0xD2;
  sfr T4L = 0xD3;
  sfr T3H = 0xD4;
  sfr T3L = 0xD5;
  sfr T2H = 0xD6;
  sfr T2L = 0xD7;
 
  sfr ACC = 0xE0;
 
 
  sfr P6 = 0xE8;
  sbit P60 = 0xE8^0;
  sbit P61 = 0xE8^1;
  sbit P62 = 0xE8^2;
  sbit P63 = 0xE8^3;
  sbit P64 = 0xE8^4;
  sbit P65 = 0xE8^5;
  sbit P66 = 0xE8^6;
  sbit P67 = 0xE8^7;
 
  sfr B = 0xF0;
 
 
  sfr P7 = 0xF8;
  sbit P70 = 0xF8^0;
  sbit P71 = 0xF8^1;
  sbit P72 = 0xF8^2;
  sbit P73 = 0xF8^3;
  sbit P74 = 0xF8^4;
  sbit P75 = 0xF8^5;
  sbit P76 = 0xF8^6;
  sbit P77 = 0xF8^7;
 
 
#line 4 "\radio\lib\FwLib_STC8\include\fw_reg_stc8h.h" /0
 
 
  sfr VRTRIM = 0xA6;
 
  sfr USBCLK = 0xDC;
 
  sfr ADCCFG = 0xDE;
  sfr IP3 = 0xDF;
 
  sfr P7M1 = 0xE1;
  sfr P7M0 = 0xE2;
  sfr DPS = 0xE3;
  sfr DPL1 = 0xE4;
  sfr DPH1 = 0xE5;
  sfr CMPCR1 = 0xE6;
  sfr CMPCR2 = 0xE7;
 
  sfr USBDAT = 0xEC;
  sfr IP3H = 0xEE;
  sfr AUXINTIF = 0xEF;
 
  sfr USBCON = 0xF4;
 
  sfr IAP_TPS = 0xF5;
 
  sfr USBADR = 0xFC;
 
  sfr RSTCFG = 0xFF;
 
 


 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 









































































































 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 615 "\radio\lib\FwLib_STC8\include\fw_reg_stc8h.h" /1
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
#line 649 "\radio\lib\FwLib_STC8\include\fw_reg_stc8h.h" /0
 
 
 
#line 158 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_cid_stc8h.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_reg_base.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_reg_base.h" /1
  
 
 
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
  
  
  
  
  
  
  
  
  
  
  
 
  
  
  
 
 
  
  
  
  
  
  
  
  
  
  
  
 
  
  
 
  
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_cid_stc8h.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_cid_stc8h.h" /0
 
 
 
 
 
#line 23 "\radio\lib\FwLib_STC8\include\fw_cid_stc8h.h" /1
  
 
  
 
  
 
  
 
  
 
  
 






  
 






  
 






  
 






  
 
#line 67 "\radio\lib\FwLib_STC8\include\fw_cid_stc8h.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 159 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
#line 18 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_sys.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_sys.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_sys.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
#line 21 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 typedef unsigned char uint8_t;
 typedef unsigned short uint16_t;
 typedef unsigned long uint32_t;
 typedef uint32_t uint64_t[2];
 
 typedef signed char int8_t;
 typedef short int16_t;
 typedef long int32_t;
 typedef int32_t int64_t[2];
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 typedef enum
 {
 HAL_State_OFF   = 0x00,
 HAL_State_ON    = 0x01,
 } HAL_State_t;
 
 typedef enum
 {
 HAL_OK      = 0x00U,
 HAL_ERROR   = 0x01U,
 HAL_BUSY    = 0x02U,
 HAL_TIMEOUT = 0x03U
 } HAL_StatusTypeDef;
 
 typedef enum
 {
 RESET = 0x0,
 SET = !RESET
 } FlagStatus;
 


 
 
 
 
 


 
 
 
 
 
 
 
 



 


 
 
 
 


 
 
 
 




 




 




 
 





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_sys.h" /0
 
 
 typedef enum
 {
 SYS_ExternalOSC_Clock       = 0x00,
 SYS_ExternalOSC_Crystal     = 0x01,
 } SYS_ExternalOSC_t;
 
 typedef enum
 {
 SYS_SysClkOutputPort_P54    = 0x00,
 SYS_SysClkOutputPort_P16    = 0x01,
 } SYS_SysClkOutputPort_t;
 







 
 


 
 
 
 





 


 
 







 
 




 


 
 







 
 




 


 
 







 
 






 
 
 


 
 







 
 






 
 
 



 
 




 



 
 
 


 
 








 
 




 
 void SYS_SetClock(void);
 void SYS_TrimClock(uint8_t vrtrim, uint8_t irtrim);
 void SYS_Delay(uint16_t t);
 void SYS_DelayUs(uint16_t t);
 
 
#line 19 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_mem.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_mem.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_mem.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_mem.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_mem.h" /0
 
 
 
 
 
 
 typedef enum
 {
 MEM_WorkRegGroup_00H_07H    = 0x00,
 MEM_WorkRegGroup_08H_0FH    = 0x01,
 MEM_WorkRegGroup_10H_17H    = 0x02,
 MEM_WorkRegGroup_18H_1FH    = 0x03,
 } MEM_WorkRegGroup_t;
 
 void MEM_SelectWorkRegGroup(MEM_WorkRegGroup_t WorkRegGroup);
 void MEM_SetOnchipExtRAM(HAL_State_t HAL_State);
 
 
 void MEM_ReadChipID(uint8_t *buff);
 
 
 
#line 21 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_gpio.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_gpio.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_gpio.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_gpio.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_gpio.h" /0
 
 
 typedef enum
 {
 GPIO_Mode_InOut_QBD  = 0x00,  
 GPIO_Mode_Output_PP  = 0x01,  
 GPIO_Mode_Input_HIP  = 0x02,  
 GPIO_Mode_InOut_OD   = 0x03,  
 } GPIO_Mode_t;
 
 typedef enum
 {
 GPIO_Port_0     = 0U,
 GPIO_Port_1     = 1U,
 GPIO_Port_2     = 2U,
 GPIO_Port_3     = 3U,
 GPIO_Port_4     = 4U,
 GPIO_Port_5     = 5U,
 
 GPIO_Port_6     = 6U,
 GPIO_Port_7     = 7U,
 
 } GPIO_Port_t;
 
 typedef enum
 {
 GPIO_Pin_0      = 0x01,
 GPIO_Pin_1      = 0x02,
 GPIO_Pin_2      = 0x04,
 GPIO_Pin_3      = 0x08,
 GPIO_Pin_4      = 0x10,
 GPIO_Pin_5      = 0x20,
 GPIO_Pin_6      = 0x40,
 GPIO_Pin_7      = 0x80,
 GPIO_Pin_All    = 0xFF,
 } GPIO_Pin_t;
 
 typedef enum
 {
 GPIO_SchmittTrigger_ON  = 0x00,
 GPIO_SchmittTrigger_OFF = 0x01,
 } GPIO_SchmittTrigger_t;
 
 typedef enum
 {
 GPIO_SwitchSpeed_High   = 0x00,
 GPIO_SwitchSpeed_Low    = 0x01,
 } GPIO_SwitchSpeed_t;
 
 typedef enum
 {
 GPIO_DriveCapability_High      = 0x00,
 GPIO_DriveCapability_Normal    = 0x01,
 } GPIO_DriveCapability_t;
 
 



 
 



 
 



 
 



 
 



 
 



 
 
 



 
 



 
 
 





 
 





 
 





 
 





 
 





 
 
 
#line 23 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_tim.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_tim.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_tim.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_tim.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_tim.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
 
 
 typedef enum
 {
 EXTI_IntPriority_Lowest  = 0x00,
 EXTI_IntPriority_Low     = 0x01,
 EXTI_IntPriority_High    = 0x02,
 EXTI_IntPriority_Highest = 0x03,
 } EXTI_IntPriority_t;
 
 typedef enum
 {
 EXTI_PortIntMode_Fall   = 0x00,
 EXTI_PortIntMode_Rise   = 0x01,
 EXTI_PortIntMode_Low    = 0x02,
 EXTI_PortIntMode_High   = 0x03,
 } EXTI_PortIntMode_t;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 59 "\radio\lib\FwLib_STC8\include\fw_exti.h" /1
  
  
 
#line 62 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
 
 
 
 
 
 
 
 
 
 
#line 72 "\radio\lib\FwLib_STC8\include\fw_exti.h" /1
  
  
  
  
  
  
  
 
#line 80 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 



 
 
#line 20 "\radio\lib\FwLib_STC8\include\fw_tim.h" /0
 
 
 typedef enum
 {
 TIM_TimerMode_16BitAuto         = 0x00,    
 TIM_TimerMode_16Bit             = 0x01,    
 TIM_TimerMode_8BitAuto          = 0x02,    
 TIM_TimerMode_16BitAutoNoInt    = 0x03     
 } TIM_TimerMode_t;
 
 int16_t TIM_Timer0n1_CalculateInitValue(uint16_t frequency, HAL_State_t freq1t, uint16_t limit);
 


 
 
 
 
 
 
 
 
 
 
 
 
 void TIM_Timer0_Config(HAL_State_t freq1t, TIM_TimerMode_t mode, uint16_t frequency);
 
 


 
 
 
 
 
 
 
 
 
 
 
 
 void TIM_Timer1_Config(HAL_State_t freq1t, TIM_TimerMode_t mode, uint16_t frequency);
 
 








 
 
 
 
 
 
 
 
 
 
 
 
 void TIM_Timer2_Config(HAL_State_t freq1t, uint8_t prescaler, uint16_t frequency);
 
 


 
 
 
 
 
 
 
 
 
 
 
 
 void TIM_Timer3_Config(HAL_State_t freq1t, uint8_t prescaler, uint16_t frequency, HAL_State_t intState);
 
 


 
 
 
 
 
 
 
 
 
 
 
 
 void TIM_Timer4_Config(HAL_State_t freq1t, uint8_t prescaler, uint16_t frequency, HAL_State_t intState);
 
 
 
#line 24 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_uart.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_uart.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_uart.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_uart.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_uart.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_exti.h" /1
  
 
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
  
  
 
 
  
 
 
  
  
  
 
 
 
  
  
  
  
  
  
  
 
 
 
  
 
 
 
  
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
  
  
  
  
  
  
  
  
 
  
  
  
  
 
  
  
  
  
  
  
  
  
 
  
  
  
 
  
  
 
  
  
  
  
  
 
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
  
  
 
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
  
 
  
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
 
  
 
  



 
 
#line 20 "\radio\lib\FwLib_STC8\include\fw_uart.h" /0
#line 20 "\radio\lib\FwLib_STC8\include\fw_uart.h" /0
 
 
 extern code char HEX_TABLE[16];
 
 int16_t UART_Timer_InitValueCalculate(uint32_t sysclk, HAL_State_t _1TMode, uint32_t baudrate);
 
 


 
 
 typedef enum
 {
 UART1_BaudSource_Timer1 = 0x00,
 UART1_BaudSource_Timer2 = 0x01,
 } UART1_BaudSource_t;
 





 
 typedef enum
 {
 UART1_AlterPort_P30_P31      = 0x00,
 UART1_AlterPort_P36_P37      = 0x01,
 UART1_AlterPort_P16_P17      = 0x02,
 UART1_AlterPort_P43_P44      = 0x03,
 } UART1_AlterPort_t;
 
 
 
 
 
 
 



 
 
 



 
 
 


 
 







 
 void UART1_Config8bitUart(UART1_BaudSource_t baudSource, HAL_State_t _1TMode, uint32_t baudrate);






 
 void UART1_Config9bitUart(UART1_BaudSource_t baudSource, HAL_State_t _1TMode, uint32_t baudrate);
 


 
 void UART1_TxChar(char dat);
 void UART1_TxHex(uint8_t hex);
 void UART1_TxString(uint8_t *str);
 
 
 
 
#line 25 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_i2c.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_i2c.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_i2c.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_i2c.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_i2c.h" /0
 
 
 typedef enum
 {
 I2C_WorkMode_Slave              = 0x00,
 I2C_WorkMode_Master             = 0x01,
 } I2C_WorkMode_t;
 
 typedef enum
 {
 I2C_MasterCmd_Wait          = 0x00,  
 I2C_MasterCmd_Start         = 0x01,  
 I2C_MasterCmd_Send          = 0x02,  

 I2C_MasterCmd_RxAck         = 0x03,  

 I2C_MasterCmd_Recv          = 0x04,  
 I2C_MasterCmd_TxAck         = 0x05,  

 I2C_MasterCmd_Stop          = 0x06,  
 I2C_MasterCmd_StartSendRxAck = 0x09,  
 I2C_MasterCmd_SendRxAck     = 0x0A,  
 I2C_MasterCmd_RecvTxAck0    = 0x0B,  
 I2C_MasterCmd_RecvNAck      = 0x0C,  
 } I2C_MasterCmd_t;
 
 typedef enum
 {
 
 I2C_AlterPort_P15_P14       = 0x00,
 I2C_AlterPort_P25_P24       = 0x01,
 I2C_AlterPort_P77_P76       = 0x02,
 I2C_AlterPort_P32_P33       = 0x03,
 } I2C_AlterPort_t;
 



 
 
 
 
 
 
 
 
 
 



 
 




 
 




 
 
 
 
 
 
 
 


 
 


 
 
 
 
 


 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
 
 
 
 uint8_t I2C_Write(uint8_t devAddr, uint8_t memAddr, uint8_t *dat, uint16_t size);
 uint8_t I2C_Read(uint8_t devAddr, uint8_t memAddr, uint8_t *buf, uint16_t size);
 
 
#line 27 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_spi.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_spi.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_spi.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_spi.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_spi.h" /0
 
 











 
 typedef enum
 {
 
 SPI_AlterPort_P12P54_P13_P14_P15    = 0x00,
 SPI_AlterPort_P22_P23_P24_P25       = 0x01,
 SPI_AlterPort_P54_P40_P41_P43       = 0x02,
 SPI_AlterPort_P35_P34_P33_P32       = 0x03,
 SPI_AlterPort_8G1K08_8Pin           = 0x00,
 } SPI_AlterPort_t;
 
 typedef enum
 {
 SPI_ClockPreScaler_4       = 0x00,
 SPI_ClockPreScaler_8       = 0x01,
 SPI_ClockPreScaler_16      = 0x02,
 SPI_ClockPreScaler_32or2   = 0x03,
 } SPI_ClockPreScaler_t;
 
 typedef enum
 {
 SPI_ClockPhase_LeadingEdge  = 0x00,  
 SPI_ClockPhase_TrailingEdge = 0x01,  
 } SPI_ClockPhase_t;
 
 typedef enum
 {
 SPI_DataOrder_MSB       = 0x00,  
 SPI_DataOrder_LSB       = 0x01,  
 } SPI_DataOrder_t;
 
 
 
 
 
 
 
 
 
 
 




 
 




 
 


 
 


 
 
 
 uint8_t SPI_TxRx(uint8_t dat);
 void SPI_TxRxBytes(uint8_t *pBuf, uint8_t len);
 
 
#line 28 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_util.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_util.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_util.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_util.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_util.h" /0
 
 
 void UTIL_Uart1_24M_9600_Init(void);
 void UTIL_Uart1_24M_115200_Init(void);
 void UTIL_Uart1_33M1776_9600_Init(void);
 void UTIL_Uart1_33M1776_115200_Init(void);
 void UTIL_Uart1_35M_9600_Init(void);
 void UTIL_Uart1_36M864_9600_Init(void);
 void UTIL_Uart1_36M864_115200_Init(void);
 
 
#line 30 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
 
 
 
#line 34 ".\lib\FwLib_STC8\include\fw_hal.h" /1
  
 
#line 36 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_rtc.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 "\radio\lib\FwLib_STC8\include\fw_rtc.h" /0
#line 18 "\radio\lib\FwLib_STC8\include\fw_rtc.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 "\radio\lib\FwLib_STC8\include\fw_rtc.h" /0
#line 19 "\radio\lib\FwLib_STC8\include\fw_rtc.h" /0
 
 
 typedef enum
 {
 RTC_ClockSource_External    = 0x00,
 RTC_ClockSource_Internal    = 0x01,
 } RTC_ClockSource_t;
 
 
 
 
 


 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
 









 
 










 
 
 
#line 38 ".\lib\FwLib_STC8\include\fw_hal.h" /0
 
 
 
 
 
 
#line 18 "user\st7567.h" /0
 
 






 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 



 
 
 
 
 
 





 
 
 
 
 
 
 
 
 
 
 





 
 
 
 
 
#line 125 "user\st7567.h" /1
  
  
 
#line 128 "user\st7567.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 typedef struct {
 uint8_t width;
 uint8_t height;
 uint8_t order;
 uint8_t bytes;
 const uint8_t *dat;
 } FontDef_t;
 
 extern code FontDef_t Font_3x5;
 extern code FontDef_t Font_5x7;
 




 
 void ST7567_WriteData(uint8_t dat);
 void ST7567_WriteSameData(uint8_t dat, uint32_t size);
 




 
 void ST7567_WriteCommand(uint8_t command);
 




 
 void ST7567_Reset(void);
 




 
 void ST7567_Init(void);
 




 
 void ST7567_SetPowerSaveMode(HAL_State_t state);
 
 




 
 void ST7567_SetBackLightState(HAL_State_t state);
 




 
 void ST7567_SetContrast(uint8_t val);
 





 
 void ST7567_UpdateScreen(void);
 





 
 void ST7567_ToggleInvert(void);
 





 
 void ST7567_Fill(uint8_t Color);
 







 
 void ST7567_DrawPixel(uint8_t x, uint8_t y, uint8_t color);
 





 
 void ST7567_GotoXY(uint16_t x, uint16_t y);
 







 
 char ST7567_Putc(char ch, FontDef_t* Font, uint8_t color);
 







 
 char ST7567_Puts(char* str, FontDef_t* Font, uint8_t color);
 









 
 void ST7567_DrawLine(uint16_t x0, uint16_t y0, uint16_t x1, uint16_t y1, uint8_t c);
 
 
#line 15 "user\ST7567.c" /0
 
  
#line 1 "C:\Keil_v5\C51\Inc\string.h" /0







 
 
 
 
 
 
 
 typedef unsigned int size_t;
 
 
 
 
 
 
 #pragma SAVE
 #pragma REGPARMS
 extern char  *strcat  (char *s1, const char *s2);
 extern char  *strncat (char *s1, const char *s2, size_t n);
 
 extern char   strcmp  (const char *s1, const char *s2);
 extern char   strncmp (const char *s1, const char *s2, size_t n);
 
 extern char  *strcpy  (char *s1, const char *s2);
 extern char  *strncpy (char *s1, const char *s2, size_t n);
 
 extern size_t strlen  (const char *);
 
 extern char  *strchr  (const char *s, char c);
 extern int    strpos  (const char *s, char c);
 extern char  *strrchr (const char *s, char c);
 extern int    strrpos (const char *s, char c);
 
 extern size_t strspn  (const char *s, const char *set);
 extern size_t strcspn (const char *s, const char *set);
 extern char  *strpbrk (const char *s, const char *set);
 extern char  *strrpbrk(const char *s, const char *set);
 extern char  *strstr  (const char *s, const char *sub);
 extern char  *strtok  (char *str, const char *set);
 
 extern char   memcmp  (const void *s1, const void *s2, size_t n);
 extern void  *memcpy  (void *s1, const void *s2, size_t n);
 extern void  *memchr  (const void *s, char val, size_t n);
 extern void  *memccpy (void *s1, const void *s2, char val, size_t n);
 extern void  *memmove (void *s1, const void *s2, size_t n);
 extern void  *memset  (void *s, char val, size_t n);
 #pragma RESTORE
 
 
#line 16 "user\ST7567.c" /0
 
 
 
 
 
 
  bit ST7567_colorInverted = RESET;
 uint8_t ST7567_currentX = 0;
 uint8_t ST7567_currentY = 0;
 static xdata uint8_t ST7567_Buffer_all[128 * 8];
 
 void ST7567_WriteData(uint8_t dat)
 {
  P35 = 0;
 SPI_TxRx(dat);
  P35 = 1;
 }
 
 void ST7567_WriteSameData(uint8_t dat, uint32_t size)
 {
  P35 = 0;
 do
 {
 SPI_TxRx(dat);
 } while (--size);
  P35 = 1;
 }
 
 void ST7567_WriteCommand(uint8_t command)
 {
  P36 = 0;
 ST7567_WriteData(command);
  P36 = 1;
 }
 
 static void ST7567_Transmit(const uint8_t *pDat, uint32_t size)
 {
  P35 = 0;
 do
 {
 SPI_TxRx(*pDat++);
 } while (--size);
  P35 = 1;
 }
 
 void ST7567_Reset(void)
 {
  P37 = 0;
 SYS_Delay(5);
  P37 = 1;
 }
 
 void ST7567_Init(void)
 {
 ST7567_Reset();
 ST7567_SetBackLightState(HAL_State_ON);
 
 ST7567_WriteCommand(0xE2);
 
 ST7567_WriteCommand(0x81);
 ST7567_WriteCommand(0x3F & 0x20); 
 
 ST7567_WriteCommand(0x20 | 0x04);
 ST7567_WriteCommand(0xA2);
 ST7567_WriteCommand(0xA0);
 ST7567_WriteCommand(0xC0);
 ST7567_WriteCommand(0xA6);
 
 ST7567_WriteCommand(0x40 | (0x00 & 0x3f));
 
 ST7567_WriteCommand(0xB0 | (0x00 & 0x07));
 
 ST7567_WriteCommand(0x10 | (0x00 & 0x0F));
 ST7567_WriteCommand(0x00 | (0x00 & 0x0F));
 
 
 ST7567_WriteCommand(0x28
 |0x04
 |0x02
 |0x01);
 ST7567_WriteCommand(0xAF);
 ST7567_WriteCommand(0xA4);
 }
 
 void ST7567_SetPowerSaveMode(HAL_State_t state)
 {
 
#line 103 "user\ST7567.c" /1
 
 
 
 
 
#line 108 "user\ST7567.c" /0
 if (state == HAL_State_ON)
 {
 ST7567_WriteCommand(0xAE);
 ST7567_WriteCommand(0xA5);
 }
 else
 {
 ST7567_WriteCommand(0xA4);
 ST7567_WriteCommand(0xAF);
 }
 
 }
 
 void ST7567_SetBackLightState(HAL_State_t state)
 {
  P12 = (state == HAL_State_ON)? SET : RESET;
 }
 
 void ST7567_SetContrast(uint8_t val)
 {
 ST7567_WriteCommand(0x81);
 ST7567_WriteCommand(0x3F & val);
 }
 
 void ST7567_UpdateScreen(void)
 {
 uint8_t i = 0, *pt = ST7567_Buffer_all;
 for (i = 0; i < 8; i++)
 {
 ST7567_WriteCommand(0xB0|(i & 0x07));
 ST7567_WriteCommand(0x10|(0 >> 4));
 ST7567_WriteCommand(0x00|(0 & 0x0F));
 ST7567_Transmit(pt + (128 * i), 128);
 }
 }
 
 void ST7567_ToggleInvert(void) 
 {
 
 ST7567_colorInverted = !ST7567_colorInverted;
 if (ST7567_colorInverted)
 {
 ST7567_WriteCommand(0xA7);
 }
 else
 {
 ST7567_WriteCommand(0xA6);
 }
 }
 
 void ST7567_Fill(uint8_t color)
 {
 
 memset((uint8_t *)ST7567_Buffer_all, (color == 0U) ? 0x00 : 0xFF, sizeof(ST7567_Buffer_all));
 }
 
 void ST7567_DrawPixel(uint8_t x, uint8_t y, uint8_t color)
 {
 uint8_t page, column;
 if (x >= 128 || y >= 64)
 {
 
 return;
 }
 
 if (color == 1U)
 {
 ST7567_Buffer_all[x + (y / 8) * 128] |= 1 << (y % 8);
 }
 else
 {
 ST7567_Buffer_all[x + (y / 8) * 128] &= ~(1 << (y % 8));
 }
 }
 
 void ST7567_GotoXY(uint16_t x, uint16_t y)
 {
 
 ST7567_currentX = x;
 ST7567_currentY = y;
 }
 
 char ST7567_Putc(char ch, FontDef_t* font, uint8_t color)
 {
 uint32_t i, b, j, k;
 
 for (i = 0; i < font->height; i++)
 {
 for (j = 0; j < font->bytes; j++)
 {
 b = font->dat[((ch - 32) * font->height + i) * font->bytes + j];
 if (font->order == 0)
 {
 for (k = 0; k < 8 && k < font->width - j * 8; k++)
 {
 if ((b << k) & 0x80)
 {
 ST7567_DrawPixel(ST7567_currentX + (j * 8) + k, (ST7567_currentY + i), (uint8_t) color);
 }
 else
 {
 ST7567_DrawPixel(ST7567_currentX + (j * 8) + k, (ST7567_currentY + i), (uint8_t) !color);
 }
 }
 }
 else
 {
 for (k = 0; k < 8 && k < font->width - j * 8; k++)
 {
 if (b & (0x0001 << k))
 {
 ST7567_DrawPixel(ST7567_currentX + (j * 8) + k, (ST7567_currentY + i), (uint8_t) color);
 }
 else
 {
 ST7567_DrawPixel(ST7567_currentX + (j * 8) + k, (ST7567_currentY + i), (uint8_t) !color);
 }
 }
 }
 }
 }
 
 
 ST7567_currentX += font->width + 1;
 
 
 return ch;
 }
 
 char ST7567_Puts(char* str, FontDef_t* Font, uint8_t color)
 {
 
 while (*str)
 {
 
 if (ST7567_Putc(*str, Font, color) != *str)
 {
 
 return *str;
 }
 
 
 str++;
 }
 
 
 return *str;
 }
 
 void ST7567_DrawLine(uint16_t x0, uint16_t y0, uint16_t x1, uint16_t y1, uint8_t c)
 {
 int16_t dx, dy, sx, sy, err, e2, i, tmp; 
 
 
 if (x0 >= 128)
 {
 x0 = 128 - 1;
 }
 if (x1 >= 128)
 {
 x1 = 128 - 1;
 }
 if (y0 >= 64)
 {
 y0 = 64 - 1;
 }
 if (y1 >= 64)
 {
 y1 = 64 - 1;
 }
 
 dx = (x0 < x1) ? (x1 - x0) : (x0 - x1); 
 dy = (y0 < y1) ? (y1 - y0) : (y0 - y1); 
 sx = (x0 < x1) ? 1 : -1; 
 sy = (y0 < y1) ? 1 : -1; 
 err = ((dx > dy) ? dx : -dy) / 2; 
 
 if (dx == 0)
 {
 if (y1 < y0)
 {
 tmp = y1;
 y1 = y0;
 y0 = tmp;
 }
 
 if (x1 < x0)
 {
 tmp = x1;
 x1 = x0;
 x0 = tmp;
 }
 
 
 for (i = y0; i <= y1; i++)
 {
 ST7567_DrawPixel(x0, i, c);
 }
 
 
 return;
 }
 
 if (dy == 0)
 {
 if (y1 < y0)
 {
 tmp = y1;
 y1 = y0;
 y0 = tmp;
 }
 
 if (x1 < x0)
 {
 tmp = x1;
 x1 = x0;
 x0 = tmp;
 }
 
 
 for (i = x0; i <= x1; i++)
 {
 ST7567_DrawPixel(i, y0, c);
 }
 
 
 return;
 }
 
 while (1)
 {
 ST7567_DrawPixel(x0, y0, c);
 if (x0 == x1 && y0 == y1)
 {
 break;
 }
 e2 = err;
 if (e2 > -dx)
 {
 err -= dy;
 x0 += sx;
 }
 if (e2 < dy)
 {
 err += dx;
 y0 += sy;
 }
 }
 }
 
 static code uint8_t Font3x5 [] = {
 0x00, 0x00, 0x00, 0x00, 0x00,    
 0x02, 0x02, 0x02, 0x00, 0x02,    
 0x05, 0x05, 0x00, 0x00, 0x00,    
 0x05, 0x07, 0x05, 0x07, 0x05,    
 0x06, 0x03, 0x06, 0x03, 0x02,    
 0x01, 0x04, 0x02, 0x01, 0x04,    
 0x03, 0x03, 0x07, 0x05, 0x06,    
 0x02, 0x02, 0x00, 0x00, 0x00,    
 0x04, 0x02, 0x02, 0x02, 0x04,    
 0x01, 0x02, 0x02, 0x02, 0x01,    
 0x05, 0x02, 0x05, 0x00, 0x00,    
 0x00, 0x02, 0x07, 0x02, 0x00,    
 0x00, 0x00, 0x00, 0x02, 0x01,    
 0x00, 0x00, 0x07, 0x00, 0x00,    
 0x00, 0x00, 0x00, 0x00, 0x02,    
 0x00, 0x04, 0x02, 0x01, 0x00,    
 0x07, 0x05, 0x05, 0x05, 0x07,    
 0x02, 0x03, 0x02, 0x02, 0x07,    
 0x07, 0x04, 0x07, 0x01, 0x07,    
 0x07, 0x04, 0x06, 0x04, 0x07,    
 0x05, 0x05, 0x07, 0x04, 0x04,    
 0x07, 0x01, 0x07, 0x04, 0x07,    
 0x07, 0x01, 0x07, 0x05, 0x07,    
 0x07, 0x04, 0x04, 0x04, 0x04,    
 0x07, 0x05, 0x07, 0x05, 0x07,    
 0x07, 0x05, 0x07, 0x04, 0x07,    
 0x00, 0x02, 0x00, 0x02, 0x00,    
 0x00, 0x02, 0x00, 0x02, 0x01,    
 0x04, 0x02, 0x01, 0x02, 0x04,    
 0x00, 0x07, 0x00, 0x07, 0x00,    
 0x01, 0x02, 0x04, 0x02, 0x01,    
 0x07, 0x04, 0x02, 0x00, 0x02,    
 0x02, 0x05, 0x07, 0x01, 0x06,    
 0x02, 0x05, 0x07, 0x05, 0x05,    
 0x03, 0x05, 0x03, 0x05, 0x03,    
 0x06, 0x01, 0x01, 0x01, 0x06,    
 0x03, 0x05, 0x05, 0x05, 0x03,    
 0x07, 0x01, 0x07, 0x01, 0x07,    
 0x07, 0x01, 0x07, 0x01, 0x01,    
 0x06, 0x01, 0x07, 0x05, 0x06,    
 0x05, 0x05, 0x07, 0x05, 0x05,    
 0x07, 0x02, 0x02, 0x02, 0x07,    
 0x04, 0x04, 0x04, 0x05, 0x02,    
 0x05, 0x05, 0x03, 0x05, 0x05,    
 0x01, 0x01, 0x01, 0x01, 0x07,    
 0x05, 0x07, 0x07, 0x05, 0x05,    
 0x05, 0x07, 0x07, 0x07, 0x05,    
 0x02, 0x05, 0x05, 0x05, 0x02,    
 0x03, 0x05, 0x03, 0x01, 0x01,    
 0x02, 0x05, 0x05, 0x05, 0x06,    
 0x03, 0x05, 0x07, 0x03, 0x05,    
 0x06, 0x01, 0x02, 0x04, 0x03,    
 0x07, 0x02, 0x02, 0x02, 0x02,    
 0x05, 0x05, 0x05, 0x05, 0x02,    
 0x05, 0x05, 0x05, 0x02, 0x02,    
 0x05, 0x05, 0x07, 0x07, 0x05,    
 0x05, 0x05, 0x02, 0x05, 0x05,    
 0x05, 0x05, 0x02, 0x02, 0x02,    
 0x07, 0x04, 0x02, 0x01, 0x07,    
 0x03, 0x01, 0x01, 0x01, 0x03,    
 0x00, 0x01, 0x02, 0x04, 0x00,    
 0x06, 0x04, 0x04, 0x04, 0x06,    
 0x02, 0x05, 0x00, 0x00, 0x00,    
 0x00, 0x00, 0x00, 0x00, 0x07,    
 0x01, 0x02, 0x00, 0x00, 0x00,    
 0x00, 0x03, 0x06, 0x05, 0x07,    
 0x01, 0x03, 0x05, 0x05, 0x03,    
 0x00, 0x06, 0x01, 0x01, 0x06,    
 0x04, 0x06, 0x05, 0x05, 0x06,    
 0x00, 0x06, 0x05, 0x03, 0x06,    
 0x04, 0x02, 0x07, 0x02, 0x02,    
 0x06, 0x05, 0x07, 0x04, 0x02,    
 0x01, 0x03, 0x05, 0x05, 0x05,    
 0x02, 0x00, 0x02, 0x02, 0x02,    
 0x04, 0x00, 0x04, 0x04, 0x03,    
 0x01, 0x05, 0x03, 0x03, 0x05,    
 0x03, 0x02, 0x02, 0x02, 0x07,    
 0x00, 0x07, 0x07, 0x07, 0x05,    
 0x00, 0x03, 0x05, 0x05, 0x05,    
 0x00, 0x02, 0x05, 0x05, 0x02,    
 0x00, 0x03, 0x05, 0x03, 0x01,    
 0x00, 0x06, 0x05, 0x06, 0x04,    
 0x00, 0x06, 0x01, 0x01, 0x01,    
 0x00, 0x06, 0x03, 0x06, 0x03,    
 0x02, 0x07, 0x02, 0x02, 0x06,    
 0x00, 0x05, 0x05, 0x05, 0x06,    
 0x00, 0x05, 0x05, 0x05, 0x02,    
 0x00, 0x05, 0x07, 0x07, 0x07,    
 0x00, 0x05, 0x02, 0x02, 0x05,    
 0x00, 0x05, 0x06, 0x04, 0x06,    
 0x00, 0x07, 0x06, 0x03, 0x07,    
 0x06, 0x02, 0x01, 0x02, 0x06,    
 0x02, 0x02, 0x02, 0x02, 0x02,    
 0x03, 0x02, 0x04, 0x02, 0x03,    
 0x00, 0x06, 0x03, 0x00, 0x00,    
 0x07, 0x07, 0x07, 0x07, 0x07,    
 };
 
 static code uint8_t Font5x7 [] = {
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,    
 0x04, 0x04, 0x04, 0x04, 0x00, 0x04, 0x00,    
 0x0a, 0x0a, 0x0a, 0x00, 0x00, 0x00, 0x00,    
 0x0a, 0x0a, 0x1f, 0x0a, 0x1f, 0x0a, 0x0a,    
 0x04, 0x1e, 0x05, 0x0e, 0x14, 0x0f, 0x04,    
 0x00, 0x19, 0x1a, 0x04, 0x0b, 0x13, 0x00,    
 0x06, 0x09, 0x05, 0x02, 0x15, 0x09, 0x16,    
 0x06, 0x04, 0x02, 0x00, 0x00, 0x00, 0x00,    
 0x08, 0x04, 0x02, 0x02, 0x02, 0x04, 0x08,    
 0x02, 0x04, 0x08, 0x08, 0x08, 0x04, 0x02,    
 0x00, 0x04, 0x15, 0x0e, 0x15, 0x04, 0x00,    
 0x00, 0x04, 0x04, 0x1f, 0x04, 0x04, 0x00,    
 0x00, 0x00, 0x00, 0x00, 0x0c, 0x08, 0x04,    
 0x00, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00,    
 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x06,    
 0x00, 0x10, 0x08, 0x04, 0x02, 0x01, 0x00,    
 0x0e, 0x11, 0x19, 0x15, 0x13, 0x11, 0x0e,    
 0x04, 0x06, 0x04, 0x04, 0x04, 0x04, 0x0e,    
 0x0e, 0x11, 0x10, 0x08, 0x04, 0x02, 0x1f,    
 0x1f, 0x08, 0x04, 0x08, 0x10, 0x11, 0x0e,    
 0x08, 0x0c, 0x0a, 0x09, 0x1f, 0x08, 0x08,    
 0x1f, 0x01, 0x0f, 0x10, 0x10, 0x11, 0x0e,    
 0x0c, 0x02, 0x01, 0x0f, 0x11, 0x11, 0x0e,    
 0x1f, 0x10, 0x08, 0x04, 0x02, 0x02, 0x02,    
 0x0e, 0x11, 0x11, 0x0e, 0x11, 0x11, 0x0e,    
 0x0e, 0x11, 0x11, 0x1e, 0x10, 0x08, 0x06,    
 0x00, 0x06, 0x06, 0x00, 0x06, 0x06, 0x00,    
 0x00, 0x06, 0x06, 0x00, 0x06, 0x04, 0x02,    
 0x08, 0x04, 0x02, 0x01, 0x02, 0x04, 0x08,    
 0x00, 0x00, 0x1f, 0x00, 0x1f, 0x00, 0x00,    
 0x02, 0x04, 0x08, 0x10, 0x08, 0x04, 0x02,    
 0x0e, 0x11, 0x10, 0x08, 0x04, 0x00, 0x04,    
 0x0e, 0x11, 0x10, 0x16, 0x1d, 0x11, 0x0e,    
 0x0e, 0x11, 0x11, 0x11, 0x1f, 0x11, 0x11,    
 0x0f, 0x11, 0x11, 0x0f, 0x11, 0x11, 0x0f,    
 0x0e, 0x11, 0x01, 0x01, 0x01, 0x11, 0x0e,    
 0x07, 0x09, 0x11, 0x11, 0x11, 0x09, 0x07,    
 0x1f, 0x01, 0x01, 0x0f, 0x01, 0x01, 0x1f,    
 0x1f, 0x01, 0x01, 0x0f, 0x01, 0x01, 0x01,    
 0x0e, 0x11, 0x01, 0x1d, 0x11, 0x11, 0x1e,    
 0x11, 0x11, 0x11, 0x1f, 0x11, 0x11, 0x11,    
 0x0e, 0x04, 0x04, 0x04, 0x04, 0x04, 0x0e,    
 0x1c, 0x08, 0x08, 0x08, 0x08, 0x09, 0x06,    
 0x11, 0x09, 0x05, 0x03, 0x05, 0x09, 0x11,    
 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x1f,    
 0x11, 0x1b, 0x15, 0x15, 0x11, 0x11, 0x11,    
 0x11, 0x11, 0x13, 0x15, 0x19, 0x11, 0x11,    
 0x0e, 0x11, 0x11, 0x11, 0x11, 0x11, 0x0e,    
 0x0f, 0x11, 0x11, 0x0f, 0x01, 0x01, 0x01,    
 0x0e, 0x11, 0x11, 0x11, 0x15, 0x09, 0x16,    
 0x0f, 0x11, 0x11, 0x0f, 0x05, 0x09, 0x11,    
 0x1e, 0x01, 0x01, 0x0e, 0x10, 0x10, 0x0f,    
 0x1f, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04,    
 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x0e,    
 0x11, 0x11, 0x11, 0x11, 0x11, 0x0a, 0x04,    
 0x11, 0x11, 0x11, 0x15, 0x15, 0x15, 0x0a,    
 0x11, 0x11, 0x0a, 0x04, 0x0a, 0x11, 0x11,    
 0x11, 0x11, 0x11, 0x0a, 0x04, 0x04, 0x04,    
 0x1f, 0x10, 0x08, 0x04, 0x02, 0x01, 0x1f,    
 0x0e, 0x02, 0x02, 0x02, 0x02, 0x02, 0x0e,    
 0x15, 0x0a, 0x15, 0x0a, 0x15, 0x0a, 0x15,    
 0x0e, 0x08, 0x08, 0x08, 0x08, 0x08, 0x0e,    
 0x04, 0x0a, 0x11, 0x00, 0x00, 0x00, 0x00,    
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1f,    
 0x02, 0x04, 0x08, 0x00, 0x00, 0x00, 0x00,    
 0x00, 0x00, 0x0e, 0x10, 0x1e, 0x11, 0x1e,    
 0x01, 0x01, 0x0d, 0x13, 0x11, 0x11, 0x0f,    
 0x00, 0x00, 0x0e, 0x01, 0x01, 0x11, 0x0e,    
 0x10, 0x10, 0x16, 0x19, 0x11, 0x11, 0x1e,    
 0x00, 0x00, 0x0e, 0x11, 0x1f, 0x01, 0x0e,    
 0x0c, 0x12, 0x02, 0x07, 0x02, 0x02, 0x02,    
 0x00, 0x1e, 0x11, 0x11, 0x1e, 0x10, 0x0e,    
 0x01, 0x01, 0x0d, 0x13, 0x11, 0x11, 0x11,    
 0x04, 0x00, 0x06, 0x04, 0x04, 0x04, 0x0e,    
 0x08, 0x00, 0x0c, 0x08, 0x08, 0x09, 0x06,    
 0x01, 0x01, 0x09, 0x05, 0x03, 0x05, 0x09,    
 0x06, 0x04, 0x04, 0x04, 0x04, 0x04, 0x0e,    
 0x00, 0x00, 0x0b, 0x15, 0x15, 0x11, 0x11,    
 0x00, 0x00, 0x0d, 0x13, 0x11, 0x11, 0x11,    
 0x00, 0x00, 0x0e, 0x11, 0x11, 0x11, 0x0e,    
 0x00, 0x00, 0x0f, 0x11, 0x0f, 0x01, 0x01,    
 0x00, 0x00, 0x16, 0x19, 0x1e, 0x10, 0x10,    
 0x00, 0x00, 0x0d, 0x13, 0x01, 0x01, 0x01,    
 0x00, 0x00, 0x0e, 0x01, 0x0e, 0x10, 0x0f,    
 0x02, 0x02, 0x07, 0x02, 0x02, 0x12, 0x0c,    
 0x00, 0x00, 0x11, 0x11, 0x11, 0x19, 0x16,    
 0x00, 0x00, 0x11, 0x11, 0x11, 0x0a, 0x04,    
 0x00, 0x00, 0x11, 0x11, 0x15, 0x15, 0x0a,    
 0x00, 0x00, 0x11, 0x0a, 0x04, 0x0a, 0x11,    
 0x00, 0x00, 0x11, 0x11, 0x1e, 0x10, 0x0e,    
 0x00, 0x00, 0x1f, 0x08, 0x04, 0x02, 0x1f,    
 0x08, 0x04, 0x04, 0x02, 0x04, 0x04, 0x08,    
 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04,    
 0x02, 0x04, 0x04, 0x08, 0x04, 0x04, 0x02,    
 0x00, 0x00, 0x02, 0x15, 0x08, 0x00, 0x00,    
 0x00, 0x1f, 0x1f, 0x1f, 0x1f, 0x1f, 0x00,    
 };
 
  code FontDef_t Font_3x5 = {3, 5, 1, 1, Font3x5};
  code FontDef_t Font_5x7 = {5, 7, 1, 1, Font5x7};
