#include <stdlib.h> 
#include <stdio.h> 
#include <xc.h> 
#include "teclado.h" 
#include "cabecera.h"
#include "LCD.h" 
int intentos=3;
char senha[16];
int i;
void configuro(void){
    //8MHz crystal
    OSCCON1 = 0x70;
    OSCFRQ = 0x03;
    OSCEN = 0x80;
    
    TRISB = 0xF0; 
    ANSELB = 0x00; 
    WPUB = 0xF0; 
    TRISD = 0x00; 
    ANSELD = 0x00; 
    LATD = 0x00; 
    
    T0CON0 = 0x80;                  //Tmr0 ON, postscaler 1:1, 8bit
    T0CON1 = 0x4B;                  //Source fsoc/4, prescaler 1:2048
    TMR0L = 110;                    //Valor de referencia de comparacion
    
    
    TRISA = 0x00;
    ANSELA = 0x00;
    
    
    teclado_init(); 
    
    
     LCD_INIT();     
}

void main() {
    configuro(); 
    char tecla = 0; 
    while(1) {
               
        if(intentos>0) {
            tecla = teclado_getc();        
            if(tecla != 0) {
            __delay_ms(500);
                if (tecla == 'D') {
                    if(senha[0]=='1' && senha[1]=='2' && senha[2]=='3' && senha[3]=='4') {
                        POS_CURSOR(1,0);
                        ESCRIBE_MENSAJE2("Bienvenido UPC");
                        LATAbits.LATA0 = 1;
                        while(1);
                    }else{
                        intentos--;
                        i=0;
                    }
                }else{
                    senha[i] = tecla;
                    LCD_ESCRIBE_VAR_CHAR(tecla, 1);
                    i++;
                }
            }
        }else{
                POS_CURSOR(1,0);
                ESCRIBE_MENSAJE2("Alerta intruso");
                while(1) {
                     if(PIR3bits.TMR0IF == 1) {
                        PIR3bits.TMR0IF = 0;
                        TMR0L = 110;
                        LATAbits.LATA1 ^= 1;
                     }
                }
        }
     
    }
}