 PROCESSOR 18F57Q43
 #include "cabecera.inc"
 PSECT pato, class=CODE, reloc=2, abs
 
pato:
    temp EQU 500H
    var1 EQU 501H
    var2 EQU 502H
    var3 EQU 503H
	ORG 000000H
	bra configuro	
 
    ORG 000020H
    
configuro:
    movlb 0
    movlw 70H;ECH    
    movwf OSCCON1,b
    movlw 70H;ECH /1   
    movwf OSCCON2,b
    movlw 80H
    movwf OSCEN,b
    
    movlb 4
    movlw 07H
    movwf TRISB, b
    bcf ANSELB, 0,b
    bcf ANSELB, 1,b
    bcf ANSELB, 2,b
    
    movlw 0b11111100
    movwf TRISD, b
    bcf ANSELD, 0,b
    bcf ANSELD, 1,b
    
inicio:    
    movlw 7
    andwf PORTB, 0, 1
    movwf temp, b
    movlw 7
    cpfseq temp, 1
    bra abre
    bsf LATD, 0, b
    bcf LATD, 1, b
    bra inicio
    
    
abre:
    bcf LATD, 0, b
    bsf LATD, 1, b
    bra inicio

end    






