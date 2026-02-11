
    PROCESSOR 18F57Q43
    #include "cab.inc"
    
    PSECT migeneradorpwm, class=CODE, reloc=2, abs
migeneradorpwm:    
    buttons EQU 500H
    dc	    EQU 501H
    i	    EQU 502H
    T       EQU 503H


    ORG 000000H
    bra configuro
    
    ORG 000100H

configuro:
    movlb 0H
    movlw 60H
    movwf OSCCON1, 1
    movlw 02H
    movwf OSCFRQ, 1
    movlw 40H
    movwf OSCEN, 1
    movlb 3H
    movlw 80H
    movwf T0CON0, 1	;TMR0 enable, 8 bits, postscaler 1:1
    movlw 40H
    movwf T0CON1, 1  ;FOSC/4, prescaler 1:1, async
    movlw 10
    movwf TMR0H, 1
    movlb 4H
    movlw 00H
    movwf TRISD, 1
    movlw 00H
    movwf ANSELD, 1
    bcf TRISE, 0, 1
    bsf TRISB, 0, 1
    bsf TRISB, 1, 1
    bcf ANSELB, 0, 1
    bcf ANSELB, 1, 1
    bsf WPUB, 0, 1
    bsf WPUB, 1, 1
    bcf ANSELE, 0, 1
    bsf LATE, 0, 1
    movlw 80H
    movwf PIE3, 1
    movlb 4H
    clrf i, 0
    movlw 14H
    movwf T, 0
    movlw 14H
    movwf dc, 0    
    
inicio:
    btfsc PIR3, 7, 1
    bra resetTMR0
logica:
    movlw 03H
    andwf PORTB, 0, 1
    ;movwf LATD, 1
    movwf buttons, 0
    movlw 00H
    cpfseq buttons, 0
    bra seguimos
    movlw 02H
    movwf dc, 0
    movlw 0b00111111
    movwf LATD, 1
    bra inicio
    
seguimos:
    movlw 01H
    cpfseq buttons, 0
    bra seguimos2
    movlw 06H
    movwf dc, 0
    movlw 0b00000110
    movwf LATD, 1
    bra inicio
    
seguimos2:
    movlw 02H
    cpfseq buttons, 0
    bra seguimos3
    movlw 10H
    movwf dc, 0
    movlw 0b01011011
    movwf LATD, 1
    bra inicio    
    
seguimos3:
    movlw 14H
    movwf dc, 0
    movlw 0b01001111
    movwf LATD, 1
    bra inicio    
        
resetTMR0:
     movf T, 0, 0
     cpfsgt i, 0
     bra genera_onda
     clrf i, 0
     bsf LATE, 0, 1
finRESET:
     movlb 3H
     movlw 10
     movwf TMR0H, 1
     movlb 4H
     bcf PIR3, 7, 1   
     bra logica
    
genera_onda: 
     movf dc, 0, 0
     cpfsgt i, 0
     bra msb
     bcf LATE, 0, 1 
     incf i, 1, 0
     bra finRESET
     
 msb:
     bsf LATE, 0, 1     
     incf i, 1, 0        
     bra finRESET          
    
end migeneradorpwm
    
    
