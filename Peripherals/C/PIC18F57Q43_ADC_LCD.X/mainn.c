#include <xc.h>
#include "cabecera.h"
#include "LCD.h"

unsigned int lectura_adc = 0;
float temporal = 0;
int digT,digR,digF,digP;
float VT,VR,VP,VF, T, F,P,R;


void configuro(void){
    //configuracion del oscilador
    OSCCON1 = 0x70;
    OSCFRQ = 0x02;
    OSCEN = 0x80;
    TRISA = 0x0F;
    ANSELA = 0x0F;
    LCD_INIT();
    //configuracion del ADC
    ADCON0bits.ADFM = 1;    //justificacion a la derecha
    ADCON0bits.CS = 1;      //fuente de reloj ADCRC
    ADPCH = 0x00;           //canal analógico RA0
    ADCON0bits.ADON = 1;      //ADC On        
}



void main(void) {
    configuro();    
    while(1){
        ADPCH = 0x00;           //canal analógico RA0       
        ADCON0bits.GO = 1;
        while(ADCON0bits.GO == 1);        //ADRESH:ADRESL
        digT = (ADRESH << 8) + ADRESL;
        VT = ((digT*5.0)/1023);
        T = (7.48*VT) + 5.27;
        POS_CURSOR(1,0);
        ESCRIBE_MENSAJE2("T:");
        LCD_ESCRIBE_VAR_INT((int) T, 2);
        ESCRIBE_MENSAJE2("C");
        
        ADPCH = 0x01;           //canal analógico RA0       
        ADCON0bits.GO = 1;
        while(ADCON0bits.GO == 1);        //ADRESH:ADRESL
        digR = (ADRESH << 8) + ADRESL;
        VR = ((digR*5.0)/1023);
        R = (18.59*VR) + 37.17;
        POS_CURSOR(1,7);
        ESCRIBE_MENSAJE2("R:");
        LCD_ESCRIBE_VAR_INT((int)R, 3);        
        ESCRIBE_MENSAJE2("lpm");

        ADPCH = 0x02;           //canal analógico RA0       
        ADCON0bits.GO = 1;
        while(ADCON0bits.GO == 1);        //ADRESH:ADRESL
        digP = (ADRESH << 8) + ADRESL;
        VP = ((digP*5.0)/1023);
        P = (13.7*VP) + 92.11;
        POS_CURSOR(2,0);
        ESCRIBE_MENSAJE2("P:");
        LCD_ESCRIBE_VAR_INT((int)P, 3);        
        ESCRIBE_MENSAJE2("Pa");        
        
        ADPCH = 0x03;           //canal analógico RA0       
        ADCON0bits.GO = 1;
        while(ADCON0bits.GO == 1);        //ADRESH:ADRESL
        digF = (ADRESH << 8) + ADRESL;
        VF = ((digF*5.0)/1023);
        F = (10.95*VF) + 6.33;
        POS_CURSOR(2,7);
        ESCRIBE_MENSAJE2("F:");
        LCD_ESCRIBE_VAR_INT((int)F, 2);        
        ESCRIBE_MENSAJE2("rpm");             
     
        __delay_ms(500);
    }
}