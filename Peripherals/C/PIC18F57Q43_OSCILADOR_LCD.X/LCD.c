#include "LCD.h"

void _write_nibble(uint8_t nibble);
void _send_byte(uint8_t value, uint8_t mode);

static char  _lcd_params;


void _write_nibble(uint8_t nibble){
    
    if( (nibble & 0b0001) == 0 )  _LCD_D4 = 0; else _LCD_D4 = 1;
    if( (nibble & 0b0010) == 0 )  _LCD_D5 = 0; else _LCD_D5 = 1;
    if( (nibble & 0b0100) == 0 )  _LCD_D6 = 0; else _LCD_D6 = 1;
    if( (nibble & 0b1000) == 0 )  _LCD_D7 = 0; else _LCD_D7 = 1;
    
    _LCD_EN = 0; 
    _LCD_EN = 1; 
    _LCD_EN = 0; 
    
    delay_us(300);
    
}
void _send_byte(uint8_t value, uint8_t mode){
    _LCD_RS = mode;
    _write_nibble( (value&0xF0)>>4 );
    _write_nibble( (value&0x0F)>>0 );   
}

void lcd_write(uint8_t letra){
    _send_byte(letra,_DATA_);
}
void lcd_command(uint8_t cmd){
    _send_byte(cmd,_COMMAND_);
}

void lcd_init(void){
    /*Configuramos los pines de la LCD en digital*/
     _ANSEL_RS = 0;
     _ANSEL_EN = 0;
     _ANSEL_D4 = 0;
     _ANSEL_D5 = 0;
     _ANSEL_D6 = 0;
     _ANSEL_D7 = 0;
     
     /*Configuramos los pines de la LCD  OUTPUT*/
     _DIR_RS = 0;
     _DIR_EN = 0;
     _DIR_D4 = 0;
     _DIR_D5 = 0;
     _DIR_D6 = 0;
     _DIR_D7 = 0;
     _DIR_D4 = 0;
     
     /*Establecemos valores logicos de los pines en cero*/
     _LCD_RS = 0;
     _LCD_EN = 0;
     _LCD_D4 = 0;
     _LCD_D5 = 0;
     _LCD_D6 = 0;
     _LCD_D7 = 0;
     
     /*Algoritmos de sincronizacion*/
     delay_ms(15);
     _write_nibble(0x03);
     delay_ms(5);
     _write_nibble(0x03);
     delay_us(100);
     _write_nibble(0x03);
     _write_nibble(0x02);
     
     lcd_command(_LCD_FUNTIONSET |_LCD_2LINE|_LCD_5x8DOTS|_LCD_4BITMODE );
     delay_ms(2);
          
     _lcd_params = _LCD_DISPLAY_ON | _LCD_CURSOR_ON  | _LCD_BLINK_ON;
     lcd_command(_LCD_DISPLAYCONTROL | _lcd_params);
     delay_ms(2);
     
     lcd_command(_LCD_CLEARDISPLAY);
     delay_ms(2);
       
}

void lcd_puts(char *str){
    while(*str){
        lcd_write(*str);
        str++;
    }
}
void lcd_set_cursor(uint8_t row, uint8_t col){
    switch(row){
        case 1: lcd_command(_LCD_SET_DDRAM_ADDR | (0x00+col-1) ); break;
        case 2: lcd_command(_LCD_SET_DDRAM_ADDR | (0x40+col-1) ); break;
        case 3: lcd_command(_LCD_SET_DDRAM_ADDR | (0x14+col-1) ); break;
        case 4: lcd_command(_LCD_SET_DDRAM_ADDR | (0x54+col-1) ); break;
    }
    delay_ms(2);
}

void lcd_clear(void){
    lcd_command(_LCD_CLEARDISPLAY);
    delay_ms(2);
}
void lcd_return_home(void){
    lcd_command(_LCD_RETURNHOME); 
    delay_ms(2);
}
void lcd_on(void){
     _lcd_params |= _LCD_DISPLAY_ON;
     lcd_command(_LCD_DISPLAYCONTROL | _lcd_params);
     delay_ms(2);
}
void lcd_off(void){
     _lcd_params &= ~_LCD_DISPLAY_ON;
     lcd_command(_LCD_DISPLAYCONTROL | _lcd_params);
     delay_ms(2);
}

void lcd_enable_blink(void){
     _lcd_params |= _LCD_BLINK_ON;
     lcd_command(_LCD_DISPLAYCONTROL | _lcd_params);
     delay_ms(2);
}
void lcd_disable_blink(void){
    _lcd_params &= ~_LCD_BLINK_ON;
     lcd_command(_LCD_DISPLAYCONTROL | _lcd_params);
     delay_ms(2);
}

void lcd_enable_cursor(void){
    _lcd_params |= _LCD_CURSOR_ON;
     lcd_command(_LCD_DISPLAYCONTROL | _lcd_params);
     delay_ms(2);
}
void lcd_disable_cursor(void){
     _lcd_params &= ~_LCD_CURSOR_ON;
     lcd_command(_LCD_DISPLAYCONTROL | _lcd_params);
     delay_ms(2);
}

void lcd_scroll_left(void){
    lcd_command(_LCD_CURSORDISPLAYSHIFT | _LCD_DISPLAY_SHIFT | _LCD_MOVELEFT);
    delay_ms(2);
}
void lcd_scroll_right(void){
    lcd_command(_LCD_CURSORDISPLAYSHIFT | _LCD_DISPLAY_SHIFT | _LCD_MOVERIGHT);
    delay_ms(2);
}