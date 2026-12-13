
#line 1 "lib\FwLib_STC8\src\fw_uart.c" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 ".\lib\FwLib_STC8\include\fw_uart.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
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
 
 
 
 
#line 18 ".\lib\FwLib_STC8\include\fw_uart.h" /0
 
  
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
 


 
 
 
 
 


 
 
 
 
 
 
 
 



 


 
 
 
 


 
 
 
 




 




 




 
 





 
 
#line 19 ".\lib\FwLib_STC8\include\fw_uart.h" /0
 
  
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 



 
 
#line 20 ".\lib\FwLib_STC8\include\fw_uart.h" /0
 
 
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
 
 
 
 
#line 15 "lib\FwLib_STC8\src\fw_uart.c" /0
 
  
#line 1 ".\lib\FwLib_STC8\include\fw_tim.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 ".\lib\FwLib_STC8\include\fw_tim.h" /0
#line 18 ".\lib\FwLib_STC8\include\fw_tim.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 ".\lib\FwLib_STC8\include\fw_tim.h" /0
#line 19 ".\lib\FwLib_STC8\include\fw_tim.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_exti.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_exti.h" /1
  
 
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
  
  
 
 
  
 
 
  
  
  
 
 
 
  
  
  
  
  
  
  
 
 
 
  
 
 
 
  
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
  
  
  
  
  
  
  
  
 
  
  
  
  
 
  
  
  
  
  
  
  
  
 
  
  
  
 
  
  
 
  
  
  
  
  
 
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
  
  
 
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
  
 
  
  
  
 
  
  
  
  
  
  
  
  
  
  
  
  
 
  
 
  



 
 
#line 20 ".\lib\FwLib_STC8\include\fw_tim.h" /0
#line 20 ".\lib\FwLib_STC8\include\fw_tim.h" /0
 
 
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
 
 
 
#line 16 "lib\FwLib_STC8\src\fw_uart.c" /0
 
  
#line 1 ".\lib\FwLib_STC8\include\fw_sys.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_conf.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_conf.h" /1
  
 
  
 
  
  
  
  
  
  
  
  
  
 
  
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
  
  
 
  
  
  
  
 
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 
 
 
  
 








  
 
 


































  
 
 
 
  
 
  
  
 
  
  
 
 
 
#line 18 ".\lib\FwLib_STC8\include\fw_sys.h" /0
#line 18 ".\lib\FwLib_STC8\include\fw_sys.h" /0
 
  
#line 1 "\radio\lib\FwLib_STC8\include\fw_types.h" /0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 16 "\radio\lib\FwLib_STC8\include\fw_types.h" /1
  
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 
  
  
  
 


 
  
  
  
  
  
 
  



 


 
  
  
 


 
  
  
  




  




  




 
  





 
 
#line 19 ".\lib\FwLib_STC8\include\fw_sys.h" /0
#line 19 ".\lib\FwLib_STC8\include\fw_sys.h" /0
 
 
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
 
 
#line 17 "lib\FwLib_STC8\src\fw_uart.c" /0
 
 
 
 int16_t UART_Timer_InitValueCalculate(uint32_t sysclk, HAL_State_t _1TMode, uint32_t baudrate)
 {
 uint32_t value;
 value = sysclk / (4 * baudrate);
 if (!_1TMode)
 value = value / 12;
 if (value > 0xFFFF)
 return 0;
 else
 return 0xFFFF - value + 1;
 }
 


 
 
 void _UART1_ConfigDynUart(UART1_BaudSource_t baudSource, HAL_State_t _1TMode, int16_t init)
 {
   ((AUXR) = (AUXR) & ~(0x01 << (0)) | ((baudSource) << (0)));
 
 if (baudSource == UART1_BaudSource_Timer1)
 {
   ((AUXR) = (AUXR) & ~(0x01 << (6)) | ((_1TMode) << (6)));
  (TMOD = TMOD & ~(0x03 << 4) | ((TIM_TimerMode_16BitAuto) << 4));
  do{ TH1 = (init >> 8); TL1 = (init & 0xFF); }while(0);
   ((TR1) = (HAL_State_ON));
 }
 
 else
 {
 
   ((AUXR) = (AUXR) & ~(0x01 << (2)) | ((_1TMode) << (2)));
  do{ T2H = (init >> 8); T2L = (init & 0xFF); }while(0);
   ((AUXR) = (AUXR) & ~(0x01 << (4)) | ((HAL_State_ON) << (4)));
 }
 }
 void UART1_Config8bitUart(UART1_BaudSource_t baudSource, HAL_State_t _1TMode, uint32_t baudrate)
 {
 uint16_t init;
 SM0=0; SM1=1;
 init = UART_Timer_InitValueCalculate((24000000UL / ((0x00 == 0) ? 1 : 0x00)), _1TMode, baudrate);
 _UART1_ConfigDynUart(baudSource, _1TMode, init);
 }
 
 void UART1_Config9bitUart(UART1_BaudSource_t baudSource, HAL_State_t _1TMode, uint32_t baudrate)
 {
 uint16_t init;
 SM0=1; SM1=1;
 init = UART_Timer_InitValueCalculate((24000000UL / ((0x00 == 0) ? 1 : 0x00)), _1TMode, baudrate);
 _UART1_ConfigDynUart(baudSource, _1TMode, init);
 }
 
 void UART1_TxChar(char dat)
 {
  (SBUF = (dat));
 while(!TI);
   ((TI) = RESET);
 }
 
 void UART1_TxHex(uint8_t hex)
 {
 UART1_TxChar(HEX_TABLE[hex >> 4]);
 UART1_TxChar(HEX_TABLE[hex & 0xF]);
 }
 
 void UART1_TxString(uint8_t *str)
 {
 while (*str) UART1_TxChar(*str++);
 }
 
 int putchar(int dat) {
  (SBUF = (dat));
 while(!TI);
   ((TI) = RESET);
 return dat;
 }
 
