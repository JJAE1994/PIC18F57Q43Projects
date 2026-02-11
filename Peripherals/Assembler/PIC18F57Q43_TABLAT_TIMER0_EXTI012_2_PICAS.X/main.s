PROCESSOR 18F57Q43
    #include "cabecera.inc"
    
    PSECT maincode, class=CODE, reloc=2, abs
   
maincode:
 
    ORG 000000H
    
    bra configuro
    
    ORG 000008H
    
    bra INT0
    
    ORG 000030H
    
    bra INT1
    
    ORG 000050H
    
    bra INT2
    
    ;ORG 00001FH
    
    ;bra TMR0_ISR
        
    
    ORG 001000H
    
linea_1: DB 38H, 7CH, 40H, 5BH
 
    ORG 001100H

linea_2: DB 06H, 54H, 78H, 03FH
    
    ORG 001200H

linea_3: DB 06H,54H, 78H, 06H
    
    ORG 001300H
   
linea_4: DB 06H, 54H, 78H, 5BH
 

configuro: 
    ;oscilador
    movlb  0H
    movlw  60H
    movwf  OSCCON1, b
    movlw  03H
    movwf  OSCFRQ, b
    movlw  40H
    movwf  OSCEN, b
    ;puertos
    movlb  4H
    movlw  80H
    movwf  TRISD,1
    movwf  ANSELD,1
    
    movlw  0xF0H
    movwf  TRISB,1
    movwf  ANSELB,1
    
    bsf     TRISA, 1, b
    bcf    ANSELA, 1, b
    bsf    WPUA, 1, b
    bsf     TRISB, 5, b
    bcf    ANSELB, 5, b
    bsf	   WPUB, 5, b
    bsf     TRISF, 2, b
    bcf    ANSELF, 2, b
    bsf	   WPUF, 2, b

    movlw 0x80H
    movwf INTCON0, 1
    movlw 01H
    movwf INT0PPS, 1; INT0 = RA1
    movlw 0DH
    movwf INT1PPS, 1; INT1 = RB5
    movlw 2AH
    movwf INT2PPS, 1; INT2 = RF2   
    
    bsf PIE1, 0, b; habilitando INT0
    bsf PIE6, 0, b; habilitando INT1
    bsf PIE10, 0, b; habilitando INT2
    
    movlw 00H
    movwf T0CON0, b
    movlw 76H
    movwf T0CON1, b       
    movlw 82H
    movwf TMR0L, b
    
    
    clrf TBLPTRU, b
    movlw HIGH linea_1
    movwf TBLPTRH, 1
    movlw LOW linea_1
    movwf TBLPTRL, 1    
bucle:
    ;bsf LATB, 1<<i
    TBLRD*+
    movlw 01H
    movwf LATB, b
    movff TABLAT, LATD
    movlw 82H
    movwf TMR0L, b
    movlw 80H
    movwf T0CON0, b
    btfss PIR3, 7, b
    bra $-1
    bcf   PIR3, 7, b
    TBLRD*+
    movlw 02H
    movwf LATB, b
    movff TABLAT, LATD
    movlw 82H
    movwf TMR0L, b
    movlw 80H
    movwf T0CON0, b
    btfss PIR3, 7, b
    bra $-1
    bcf   PIR3, 7, b
    TBLRD*+
    movlw 04H
    movwf LATB, b
    movff TABLAT, LATD
    movlw 82H
    movwf TMR0L, b
    movlw 80H
    movwf T0CON0, b
    btfss PIR3, 7, b
    bra $-1
    bcf   PIR3, 7 , b  
    TBLRD*+
    movlw 08H
    movwf LATB, b
    movff TABLAT, LATD
    movlw 82H
    movwf TMR0L, b
    movlw 80H
    movwf T0CON0, b
    btfss PIR3, 7, b
    bra $-1
    bcf   PIR3, 7, b
    clrf TBLPTRL, b
    bra bucle        
    
INT0:
    movlw HIGH linea_2
    movwf TBLPTRH, 1
    movlw LOW linea_2
    movwf TBLPTRL, 1   
    retfie
    
INT1:
    movlw HIGH linea_3
    movwf TBLPTRH, 1
    movlw LOW linea_3
    movwf TBLPTRL, 1   
    retfie
    
INT2:
    movlw HIGH linea_4
    movwf TBLPTRH, 1
    movlw LOW linea_4
    movwf TBLPTRL, 1
    retfie
    
end maincode