
#line 1 "rda5807.c" /0
 
 
 
  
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
 
 
#line 4 "rda5807.c" /0
 
  
#line 1 "C:\Keil_v5\C51\Inc\STC\STC8H.H" /0
 
 
 
 
 
 
 
 sfr         P0          =           0x80;
 sbit    P00         =           P0^0;
 sbit    P01         =           P0^1;
 sbit    P02         =           P0^2;
 sbit    P03         =           P0^3;
 sbit    P04         =           P0^4;
 sbit    P05         =           P0^5;
 sbit    P06         =           P0^6;
 sbit    P07         =           P0^7;
 
 sfr         SP          =           0x81;
 sfr         DPL         =           0x82;
 sfr         DPH         =           0x83;
 
 sfr         S4CON       =           0x84;
 
 
 
 
 
 
 
 
 
 sfr         S4BUF       =           0x85;
 
 sfr         PCON        =           0x87;
 
 
 
 
 
 
 
 
 
 sfr         TCON        =           0x88;
 sbit    TF1         =           TCON^7;
 sbit    TR1         =           TCON^6;
 sbit    TF0         =           TCON^5;
 sbit    TR0         =           TCON^4;
 sbit    IE1         =           TCON^3;
 sbit    IT1         =           TCON^2;
 sbit    IE0         =           TCON^1;
 sbit    IT0         =           TCON^0;
 
 sfr         TMOD        =           0x89;
 
 
 
 
 
 
 
 
 
 sfr         TL0         =           0x8a;
 sfr         TL1         =           0x8b;
 sfr         TH0         =           0x8c;
 sfr         TH1         =           0x8d;
 
 sfr         AUXR        =           0x8e;
 
 
 
 
 
 
 
 
 
 sfr         INTCLKO     =           0x8f;
 
 
 
 
 
 
 
 sfr         P1          =           0x90;
 sbit    P10         =           P1^0;
 sbit    P11         =           P1^1;
 sbit    P12         =           P1^2;
 sbit    P13         =           P1^3;
 sbit    P14         =           P1^4;
 sbit    P15         =           P1^5;
 sbit    P16         =           P1^6;
 sbit    P17         =           P1^7;
 
 sfr         P1M1        =           0x91;
 sfr         P1M0        =           0x92;
 sfr         P0M1        =           0x93;
 sfr         P0M0        =           0x94;
 sfr         P2M1        =           0x95;
 sfr         P2M0        =           0x96;
 
 sfr         SCON        =           0x98;
 sbit    SM0         =           SCON^7;
 sbit    SM1         =           SCON^6;
 sbit    SM2         =           SCON^5;
 sbit    REN         =           SCON^4;
 sbit    TB8         =           SCON^3;
 sbit    RB8         =           SCON^2;
 sbit    TI          =           SCON^1;
 sbit    RI          =           SCON^0;
 
 sfr         SBUF        =           0x99;
 
 sfr         S2CON       =           0x9a;
 
 
 
 
 
 
 
 
 
 sfr         S2BUF       =           0x9b;
 
 sfr         IRCBAND     =           0x9d;
 
 
 
 
 
 sfr         LIRTRIM     =           0x9e;
 sfr         IRTRIM      =           0x9f;
 
 sfr         P2          =           0xa0;
 sbit    P20         =           P2^0;
 sbit    P21         =           P2^1;
 sbit    P22         =           P2^2;
 sbit    P23         =           P2^3;
 sbit    P24         =           P2^4;
 sbit    P25         =           P2^5;
 sbit    P26         =           P2^6;
 sbit    P27         =           P2^7;
 
 sfr         BUS_SPEED   =           0xa1;
 
 sfr         P_SW1       =           0xa2;
 
 
 
 
 
 
 
 
 
 sfr         VRTRIM      =           0xa6;
 
 sfr         IE          =           0xa8;
 sbit    EA          =           IE^7;
 sbit    ELVD        =           IE^6;
 sbit    EADC        =           IE^5;
 sbit    ES          =           IE^4;
 sbit    ET1         =           IE^3;
 sbit    EX1         =           IE^2;
 sbit    ET0         =           IE^1;
 sbit    EX0         =           IE^0;
 
 sfr         SADDR       =           0xa9;
 sfr         WKTCL       =           0xaa;
 sfr         WKTCH       =           0xab;
 
 
 sfr         S3CON       =           0xac;
 
 
 
 
 
 
 
 
 
 sfr         S3BUF       =           0xad;
 sfr         TA          =           0xae;
 sfr         IE2         =           0xaf;
 
 
 
 
 
 
 
 
 
 sfr         P3          =           0xb0;
 sbit    P30         =           P3^0;
 sbit    P31         =           P3^1;
 sbit    P32         =           P3^2;
 sbit    P33         =           P3^3;
 sbit    P34         =           P3^4;
 sbit    P35         =           P3^5;
 sbit    P36         =           P3^6;
 sbit    P37         =           P3^7;
 
 sbit    RD          =           P3^7;
 sbit    WR          =           P3^6;
 sbit    T1          =           P3^5;
 sbit    T0          =           P3^4;
 sbit    INT1        =           P3^3;
 sbit    INT0        =           P3^2;
 sbit    TXD         =           P3^1;
 sbit    RXD         =           P3^0;
 
 sfr         P3M1        =           0xb1;
 sfr         P3M0        =           0xb2;
 sfr         P4M1        =           0xb3;
 sfr         P4M0        =           0xb4;
 
 sfr         IP2         =           0xb5;
 
 
 
 
 
 
 
 
 
 sfr         IP2H        =           0xb6;
 
 
 
 
 
 
 
 
 
 sfr         IPH         =           0xb7;
 
 
 
 
 
 
 
 
 sfr         IP          =           0xb8;
 sbit    PLVD        =           IP^6;
 sbit    PADC        =           IP^5;
 sbit    PS          =           IP^4;
 sbit    PT1         =           IP^3;
 sbit    PX1         =           IP^2;
 sbit    PT0         =           IP^1;
 sbit    PX0         =           IP^0;
 
 sfr         SADEN       =           0xb9;
 
 sfr         P_SW2       =           0xba;
 
 
 
 
 
 
 
 
 sfr         ADC_CONTR   =           0xbc;
 
 
 
 
 
 sfr         ADC_RES     =           0xbd;
 sfr         ADC_RESL    =           0xbe;
 
 sfr         P4          =           0xc0;
 sbit    P40         =           P4^0;
 sbit    P41         =           P4^1;
 sbit    P42         =           P4^2;
 sbit    P43         =           P4^3;
 sbit    P44         =           P4^4;
 sbit    P45         =           P4^5;
 sbit    P46         =           P4^6;
 sbit    P47         =           P4^7;
 
 sfr         WDT_CONTR   =           0xc1;
 
 
 
 
 
 sfr         IAP_DATA    =           0xc2;
 sfr         IAP_ADDRH   =           0xc3;
 sfr         IAP_ADDRL   =           0xc4;
 sfr         IAP_CMD     =           0xc5;
 sfr         IAP_TRIG    =           0xc6;
 
 sfr         IAP_CONTR   =           0xc7;
 
 
 
 
 
 sfr         P5          =           0xc8;
 sbit    P50         =           P5^0;
 sbit    P51         =           P5^1;
 sbit    P52         =           P5^2;
 sbit    P53         =           P5^3;
 sbit    P54         =           P5^4;
 sbit    P55         =           P5^5;
 sbit    P56         =           P5^6;
 sbit    P57         =           P5^7;
 
 sfr         P5M1        =           0xc9;
 sfr         P5M0        =           0xca;
 sfr         P6M1        =           0xcb;
 sfr         P6M0        =           0xcc;
 
 sfr         SPSTAT      =           0xcd;
 
 
 
 sfr         SPCTL       =           0xce;
 
 
 
 
 
 
 
 
 
 sfr         SPDAT       =           0xcf;
 
 sfr         PSW         =           0xd0;
 sbit    CY          =           PSW^7;
 sbit    AC          =           PSW^6;
 sbit    F0          =           PSW^5;
 sbit    RS1         =           PSW^4;
 sbit    RS0         =           PSW^3;
 sbit    OV          =           PSW^2;
 sbit    F1          =           PSW^1;
 sbit    P           =           PSW^0;
 
 sfr         T4T3M       =           0xd1;
 
 
 
 
 
 
 
 
 
 sfr         T4H         =           0xd2;
 sfr         T4L         =           0xd3;
 sfr         T3H         =           0xd4;
 sfr         T3L         =           0xd5;
 sfr         T2H         =           0xd6;
 sfr         T2L         =           0xd7;
 
 sfr         T3T4M       =           0xd1;
 sfr         TH4         =           0xd2;
 sfr         TL4         =           0xd3;
 sfr         TH3         =           0xd4;
 sfr         TL3         =           0xd5;
 sfr         TH2         =           0xd6;
 sfr         TL2         =           0xd7;
 
 sfr         USBCLK      =           0xdc;
 sfr         PLLCR       =           0xdc;
 sfr         MDU32SR     =           0xdd;
 
 sfr         ADCCFG      =           0xde;
 
 
 sfr         IP3         =           0xdf;
 
 
 
 
 sfr         ACC         =           0xe0;
 sfr         P7M1        =           0xe1;
 sfr         P7M0        =           0xe2;
 sfr         DPS         =           0xe3;
 sfr         DPL1        =           0xe4;
 sfr         DPH1        =           0xe5;
 
 sfr         CMPCR1      =           0xe6;
 
 
 
 
 
 
 
 sfr         CMPCR2      =           0xe7;
 
 
 
 sfr         P6          =           0xe8;
 sbit    P60         =           P6^0;
 sbit    P61         =           P6^1;
 sbit    P62         =           P6^2;
 sbit    P63         =           P6^3;
 sbit    P64         =           P6^4;
 sbit    P65         =           P6^5;
 sbit    P66         =           P6^6;
 sbit    P67         =           P6^7;
 
 sfr         USBDAT      =           0xec;
 sfr         MDU32CR     =           0xed;
 
 sfr         IP3H        =           0xee;
 
 
 
 
 sfr         AUXINTIF    =           0xef;
 
 
 
 
 
 
 
 sfr         B           =           0xf0;
 
 sfr         USBCON      =           0xf4;
 
 
 
 
 
 
 
 
 
 sfr         IAP_TPS     =           0xf5;
 
 sfr         P7          =           0xf8;
 sbit    P70         =           P7^0;
 sbit    P71         =           P7^1;
 sbit    P72         =           P7^2;
 sbit    P73         =           P7^3;
 sbit    P74         =           P7^4;
 sbit    P75         =           P7^5;
 sbit    P76         =           P7^6;
 sbit    P77         =           P7^7;
 
 sfr         USBADR      =           0xfc;
 
 sfr         RSTCFG      =           0xff;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
#line 5 "rda5807.c" /0
 
  
#line 1 "C:\Keil_v5\C51\Inc\intrins.h" /0






 
 
 
 
 
 #pragma SAVE
 
 
#line 15 "C:\Keil_v5\C51\Inc\intrins.h" /1
 
 
 
#line 18 "C:\Keil_v5\C51\Inc\intrins.h" /0
 
 extern void          _nop_     (void);
 extern bit           _testbit_ (bit);
 extern unsigned char _cror_    (unsigned char, unsigned char);
 extern unsigned int  _iror_    (unsigned int,  unsigned char);
 extern unsigned long _lror_    (unsigned long, unsigned char);
 extern unsigned char _crol_    (unsigned char, unsigned char);
 extern unsigned int  _irol_    (unsigned int,  unsigned char);
 extern unsigned long _lrol_    (unsigned long, unsigned char);
 extern unsigned char _chkfloat_(float);
 
#line 29 "C:\Keil_v5\C51\Inc\intrins.h" /1
 
 
 
#line 32 "C:\Keil_v5\C51\Inc\intrins.h" /0
 
 extern void          _push_    (unsigned char _sfr);
 extern void          _pop_     (unsigned char _sfr);
 
 
 #pragma RESTORE
 
 
 
#line 6 "rda5807.c" /0
 
 
 #pragma ot(0) 
 
 
 
 
 
 typedef unsigned char uint8;
 typedef unsigned short int uint16;
 
 sbit WS2812_PIN = P1^1; 
 
 
 sbit KEY_VOL_UP   = P1^3;
 sbit KEY_VOL_DOWN = P1^2;
 sbit KEY_FREQ_UP  = P1^7;
 sbit KEY_FREQ_DN  = P1^6;
 sbit KEY_POWER  = P5^4;
 
 
 
 uint8 current_volume = 10;   
 uint16 current_freq  = 986;  
 
 
 void Wait() { while (!((*(unsigned char volatile xdata *)0xfe82) & 0x40)); (*(unsigned char volatile xdata *)0xfe82) &= ~0x40; }
 void Start() { (*(unsigned char volatile xdata *)0xfe81) = 0x01; Wait(); }
 void SendData(char dat) { (*(unsigned char volatile xdata *)0xfe86) = dat; (*(unsigned char volatile xdata *)0xfe81) = 0x02; Wait(); }
 void RecvACK() { (*(unsigned char volatile xdata *)0xfe81) = 0x03; Wait(); }
 void Stop(void) { (*(unsigned char volatile xdata *)0xfe81) = 0x06; Wait(); }
 
 
 unsigned char RecvData() {
  (*(unsigned char volatile xdata *)0xfe81) = 0x04;
 Wait();
 return (*(unsigned char volatile xdata *)0xfe87);
 }
 
 
 void SendACK(bit nack) {
  (*(unsigned char volatile xdata *)0xfe82) = nack ? 0x01 : 0x00;
  (*(unsigned char volatile xdata *)0xfe81) = 0x05;
 Wait();
 }
 
 
 void Delay50us(void) { unsigned char i = 125; while (--i); }
 void Delay1ms(void) { unsigned char i, j; i = 26; j = 247; do { while (--j); } while (--i); }
 void Delay(uint16 n) { uint16 i; for (i = 0; i < n; i++) Delay1ms(); }
 
 
 void RDA5807N_SendRegData(uint8 addrw, uint8 RegAddr, uint8 DATH, uint8 DATL)
 {
 Start(); SendData(addrw); RecvACK();
 SendData(RegAddr); RecvACK();
 SendData(DATH); RecvACK();
 SendData(DATL); RecvACK();
 Stop(); 
 }
 
 void RDA5807N_PowerOn(void)
 {
 RDA5807N_SendRegData(0x22, 0x02, 0xD0, 0x01); 
 Delay(70);
 RDA5807N_SendRegData(0x22, 0x04, 0x00, 0x10);  
 Delay(70);
 RDA5807N_SendRegData(0x22, 0x05, 0x88, (0x80 | current_volume)); 
 }
 
 
 void RDA5807_SetFreq(uint16 freq_10x)
 {
 uint16 tune = (freq_10x * 4) - 8750;  
 uint8 datH = 0x40 | (tune >> 8);      
 uint8 datL = tune & 0xFF;
 RDA5807N_SendRegData(0x22, 0x03, datH, datL);
 }
 
 
 void RDA5807_SetVolume(uint8 vol)
 {
 if(vol > 15) vol = 15;
 
 RDA5807N_SendRegData(0x22, 0x05, 0x88, (0x80 | vol)); 
 }
 
 void RDA5807N_SeekUp(void)  
 {
 RDA5807N_SendRegData(0x22,0x02,0xD3,0x01);
 }
 
 void RDA5807N_SeekDown(void)  
 {
 RDA5807N_SendRegData(0x22,0x02,0xD3-2,0x01);
 }
 
 
 void WS2812_SendByte(unsigned char dat)
 {
 unsigned char j;
 for (j = 0; j < 8; j++)
 {
 if (dat & 0x80) 
 {
 WS2812_PIN = 1;
 _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
 _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
 WS2812_PIN = 0;
 _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
 _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
 }
 else 
 {
 WS2812_PIN = 1;
 _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
 WS2812_PIN = 0;
 _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
 _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_(); _nop_();
 }
 dat <<= 1;
 }
 }
 
 void WS2812_SetRGB(unsigned char r, unsigned char g, unsigned char b)
 {
 WS2812_PIN = 0; Delay50us();
 WS2812_SendByte(g); WS2812_SendByte(r); WS2812_SendByte(b);
 }
 
 
 void Key_Scan()
 {
 
 if (KEY_VOL_UP == 0) { Delay(5); if (KEY_VOL_UP == 0) { if(current_volume < 15) { current_volume++; RDA5807_SetVolume(current_volume); } } }
 if (KEY_VOL_DOWN == 0) { Delay(5); if (KEY_VOL_DOWN == 0) { if(current_volume > 0) { current_volume--; RDA5807_SetVolume(current_volume); } } }
 
 if (KEY_FREQ_UP == 0) { Delay(5); if (KEY_FREQ_UP == 0)  RDA5807N_SeekUp();  }
 if (KEY_FREQ_DN == 0) { Delay(5); if (KEY_FREQ_DN == 0)  RDA5807N_SeekDown(); }
 }
 
 
 
 
 
 unsigned int RDA5807N_ReadRegData(unsigned char RegAddr) {
 unsigned char datH, datL;
 unsigned int result;
 
 Start();
 SendData(0x22); RecvACK();  
 SendData(RegAddr);  RecvACK();  
 
 Start();                        
 SendData(0x23); RecvACK();  
 
 datH = RecvData(); SendACK(0);  
 datL = RecvData(); SendACK(1);  
 Stop();
 
 result = ((unsigned int)datH << 8) | datL;  
 return result;
 }
 
 
 unsigned int RDA5807_GetFreq(void) {
 unsigned int reg0A_val;
 unsigned int channel;
 unsigned int freq_10x;
 
 reg0A_val = RDA5807N_ReadRegData(0x0A);  
 channel = reg0A_val & 0x03FF;            
 
 
 
 freq_10x = 875 + channel; 
 
 return freq_10x; 
 }
 
 
 unsigned char RDA5807_GetVolume(void) {
 unsigned int reg05_val;
 unsigned char vol;
 
 reg05_val = RDA5807N_ReadRegData(0x05);  
 vol = reg05_val & 0x000F;                
 
 return (unsigned char)vol;
 }
 
 
 
 
 void rda5807_init(void)
 {
 P1M0 = 0x00; P1M1 = 0x00;  
 P3M0 = 0x00; P3M1 = 0x00;
 P5M0 = 0x00; P5M1 = 0x00; 
 
 P_SW2 = 0x80; 
  (*(unsigned char volatile xdata *)0xfe80) = 0xCE;  
 
 RDA5807N_PowerOn(); 
 Delay(60);
 RDA5807N_SeekUp();
 
 WS2812_SetRGB(0, 0, 0); 
 
 
 }
 
 
 unsigned char RDA5807_GetRSSI(void) {
 return (unsigned char)(RDA5807N_ReadRegData(0x0B) >> 9);
 }
 
 
 bit RDA5807_SeekBusy(void) {
 return (RDA5807N_ReadRegData(0x0A) & 0x8000) ? 0 : 1;
 }
 
 
 static unsigned char fx_hue = 0, fx_breath = 0;
 
 
 static void WS2812_HSV(unsigned char hue, unsigned char val)
 {
 unsigned char sec = hue / 43;
 unsigned char t   = hue % 43;
 unsigned int  x   = ((unsigned int)t * 256) / 43;   
 unsigned char r, g, b;
 
 switch (sec) {
 case 0: r = 255;       g = x;         b = 0;   break;  
 case 1: r = 255 - x;   g = 255;       b = 0;   break;  
 case 2: r = 0;         g = 255;       b = x;   break;  
 case 3: r = 0;         g = 255 - x;   b = 255; break;  
 case 4: r = x;         g = 0;         b = 255; break;  
 default: r = 255;      g = 0;         b = 255 - x; break;  
 }
 
 WS2812_SetRGB((unsigned char)(((unsigned int)r * val) >> 9),
 (unsigned char)(((unsigned int)g * val) >> 9),
 (unsigned char)(((unsigned int)b * val) >> 9));
 }
 
 
 
 
 void WS2812_Effect(bit seeking)
 {
 unsigned char val;
 
 if (seeking) {
 fx_hue += 40;                        
 val = 255;
 } else {
 fx_hue += 3;                         
 fx_breath += 2;                      
 if (fx_breath < 128) val = fx_breath << 1;
 else                 val = (255 - fx_breath) << 1;
 }
 WS2812_HSV(fx_hue, val);
 }
