#include <xc.h>
#include "config.h"
#include "LCD.h"

char fig_1[8]={4,14,31,14,14,14,0,0};
char fig_2[8]={14,27,30,28,24,28,30,15};

void Clock_Init() {
    OSCCON1bits.NOSC = 0b110;
    OSCCON1bits.NDIV = 0b000;
    OSCFRQ = 0b1000;
}

int main(void){
    
    Clock_Init();
    lcd_init();
    
   
    
    lcd_set_cursor(2,5);
    lcd_puts("Hola todos");
    
    delay_ms(2000);
    
    lcd_clear();
    
    delay_ms(2000);
    
    lcd_disable_blink();
    delay_ms(2000);
    
    lcd_disable_cursor();
    delay_ms(2000);
    
    lcd_enable_cursor();
    delay_ms(2000);
    lcd_enable_blink();
    delay_ms(2000);
    
    lcd_off();
    delay_ms(2000);
    
    lcd_on();
    
    lcd_set_cursor(1,5);
    lcd_puts("iSebass");
    
    
    while(1){
        lcd_scroll_right();
        delay_ms(1000);
        lcd_scroll_right();
        delay_ms(1000);
        lcd_scroll_right();
        delay_ms(1000);
        
        lcd_scroll_left();
        delay_ms(2000);
        lcd_scroll_left();
        delay_ms(2000);
        lcd_scroll_left();
        delay_ms(2000);
    }
    return 0;
}

       // _send_byte('A',_DATA_);   // A = 0100 0001
       // _send_byte('B',_DATA_);   // R = 0101 0010