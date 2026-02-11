 PROCESSOR 18F57Q43
 #include "cabecera.inc"
 PSECT pato, class=CODE, reloc=2, abs
 
pato:
    veces EQU 500H
    var1 EQU 501H
    var2 EQU 502H
    var3 EQU 503H
    temp EQU 504H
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
    bcf TRISB, 5,b
    bcf ANSELB, 5,b
    bsf TRISD, 0,b
    bsf TRISD, 1,b
    bcf ANSELD, 0,b
    bcf ANSELD, 1,b 
    
    clrf veces,b
    
inicio:
    btfss PORTD, 0, 1
    bra eval_RD1
estado_boton:
    btfsc PORTD, 0, 1
    bra estado_boton
    movlw 0
bucle:
    cpfseq veces, 1
    bra titilar
    clrf veces,b
    bra inicio
    
titilar:
    bsf LATB, 5, b
    call retardo
    bcf LATB, 5, b
    call retardo
    movwf temp, b
    incf temp, 0, 1
    bra bucle
    
eval_RD1:
    btfsc PORTD, 1, 1
    bra inicio
estado_boton2:
    btfss PORTD, 1, 1
    bra estado_boton2
    incf veces, b    
    bra inicio
    
retardo:
    movlw 100
    movwf var1, b
xxx:
    movlw 250
    movwf var2, b
yyy:
    movlw 5
    movwf var3, b
zzz:
    decfsz var3,1,1
    goto zzz
    decfsz var2,1,1
    goto yyy
    decfsz var1,1,1
    goto xxx
    return
end    



