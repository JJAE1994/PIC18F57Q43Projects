 PROCESSOR 18F57Q43
 #include "cabecera.inc"
 PSECT pato, class=CODE, reloc=2, abs
 
	var1 EQU 500H
	var2 EQU 501H
	var3 EQU 502H
	ORG 000000H
	bra configuro
ORG 000700H	
MP: DB 13H, 31H, 76H, 67FH, 0b10101111, 3DH, 7CH, 6EH, 49H, 8BH
 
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
    
    clrf TBLPTRU, b
    movlw HIGH MP
    movwf TBLPTRH, b
    movlw LOW MP
    movwf TBLPTRL, b
    
    bsf TRISB, 0,b
    bcf ANSELB, 0,b    
    clrf TRISD, b
    clrf ANSELD, b     
inicio:
    btfss PORTB, 0, 1
    bra inicio
datos:
    TBLRD*
    movf TABLAT, w, b
    movwf LATD, b
    call retardo
    incf TBLPTRL,f,b
    movlw 0AH
    cpfseq TBLPTRL, 1
    bra reset_puntero
    bra datos

    
reset_puntero:
    clrf TBLPTRU, b
    movlw HIGH MP
    movwf TBLPTRH, b
    movlw LOW MP
    movwf TBLPTRL, b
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

   
  


