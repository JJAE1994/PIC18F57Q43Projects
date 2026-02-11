    PROCESSOR 18F57Q43			    ;Se Define el PIC
    #include "cabecera.inc"		

    PSECT code, reloc=2, abs		    ;reloc=2 (gamma alta) delta=2 (gamma media y baja)
    temp	EQU 20H
    tope	EQU 21H
    ORG	    00000H			    ;Vector de Reset
    goto    configuro
    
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
    movlw 62H        ;TMR0H = 98
    movwf TMR0H, 1   
    movlb 4H   
    bcf	    TRISB,5, 1
    bcf	    ANSELB,5, 1
    movlw 80H
    movwf PIE3, 1
    clrf temp, 0
    movlw 100
    movwf tope, 0
    bcf	    LATB,5, 1

inicio:
    btfsc PIR3, 7, 1
    bra resetTMR0
logica:
    movlw 12
    cpfseq temp, 0
    bra diecinueve
    bsf LATB, 5, 1
    bra inicio
    
diecinueve:
    movlw 19
    cpfseq temp, 0
    bra veinticinco
    bcf LATB, 5, 1
    bra inicio
    
veinticinco:
    movlw 25
    cpfseq temp, 0
    bra veintinueve
    bsf LATB, 5, 1
    bra inicio 
    
veintinueve:
    movlw 29
    cpfseq temp, 0
    bra cuarentaycuatro
    bcf LATB, 5, 1
    bra inicio    
    
    
cuarentaycuatro:
    movlw 44
    cpfseq temp, 0
    bra setentayseis
    bsf LATB, 5, 1
    bra inicio       
    
setentayseis:
    movlw 76
    cpfseq temp, 0
    bra ochentaycuatro
    bcf LATB, 5, 1
    bra inicio    
    
 ochentaycuatro:
    movlw 84
    cpfseq temp, 0
    bra noventayocho
    bsf LATB, 5, 1
    bra inicio      
    
  noventayocho:
    movlw 98
    cpfseq temp, 0
    bra inicio
    bcf LATB, 5, 1
    bra inicio    

        
resetTMR0:
     movf tope, 0, 0
     cpfsgt temp, 0
     bra aumentatemp
     clrf temp, 0
     bcf LATB, 5, 1
finRESET:
     movlb 3H
     movlw 62H
     movwf TMR0H, 1
     movlb 4H
     bcf PIR3, 7, 1   
     bra logica
    
aumentatemp: 
     incf temp, 1, 0  
     bra finRESET   
    
    
end 