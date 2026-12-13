#ifndef _EEPROM_H_
#define _EEPROM_H_

bit EEPROM_Load(unsigned int *freq, unsigned char *vol);       // 读取保存的频率/音量, 0=无效(首次开机)
void EEPROM_Save(unsigned int freq, unsigned char vol);        // 保存频率/音量到IAP EEPROM

#endif
