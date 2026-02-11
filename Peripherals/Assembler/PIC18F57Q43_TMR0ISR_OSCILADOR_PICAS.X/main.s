    PROCESSOR 18F57Q43			    ;Se Define el PIC
    #include "cabecera.inc"		

    PSECT code, reloc=2, abs		    ;reloc=2 (gamma alta) delta=2 (gamma media y baja)
    cuarentahz	EQU 20H
    veintehz	EQU 21H
    diezhz	EQU 22H
    ORG	    00000H			    ;Vector de Reset
    goto    configuro
    
    ORG	    00008H
    goto    TMR0_ISR
    
    ORG	    00100H			    
    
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
    movlw 4AH
    movwf T0CON1, 1  ;FOSC/4, prescaler 1:1024, async
    movlw 0x3CH
    movwf TMR0H, 1
    movlw 0xB0H
    movwf TMR0L, 1       
    movlb 4H   
    bcf	    TRISD,0, 1
    bcf	    TRISD,1, 1
    bcf	    TRISD,2, 1
    bcf	    TRISD,3, 1
    movlw 00H
    movwf ANSELD, 1
    movlw 80H
    movwf PIE3, 1
    movlw 0xC0H
    movwf INTCON0, 1
    clrf cuarentahz, 0
    clrf veintehz, 0
    clrf diezhz, 0
    bcf	    LATD,0, 1
    bcf	    LATD,1, 1
    bcf	    LATD,2, 1
    bcf	    LATD,3, 1
inicio:
    nop
    goto inicio
    
TMR0_ISR:
    btg	    LATD,0, 1
    
eval_cuarenta:
    movlw 1
    subwf cuarentahz, 0, 0; w = cuarentahz - w
    btfsc STATUS, 2, 1;¿cuarentahz!=2?
    goto restart_cuarenta
    incf cuarentahz, 1, 0
    goto eval_veinte
    
restart_cuarenta:
    btg LATD, 1, 1
    clrf cuarentahz, 0
    goto eval_veinte
    
eval_veinte:
    movlw 3
    subwf veintehz, 0, 0; w = veintehz - w
    btfsc STATUS, 2, 1;¿veintehz!=2?
    goto restart_veinte
    incf veintehz, 1, 0
    goto eval_diez
    
restart_veinte:
    btg LATD, 2, 1
    clrf veintehz, 0
    goto eval_diez    
    
eval_diez:
    movlw 7
    subwf diezhz, 0, 0; w = diezhz - w
    btfsc STATUS, 2, 1;¿diezhz!=2?
    goto restart_diez
    incf diezhz,1,0
    goto fin_isr
    
restart_diez:
    btg LATD, 3, 1
    clrf diezhz, 0
    goto fin_isr
    
fin_isr:
    movlb 03H
    movlw 0x3CH
    movwf TMR0H, 1
    movlw 0xB0H
    movwf TMR0L, 1  
    movlb 04H
    bcf PIR3, 7, 1    
    retfie

END


    
    
    
    
    
    
    
    
