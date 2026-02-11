 PROCESSOR 18F57Q43
 #include "cabecera.inc"
 
 i EQU 500H
 j EQU 501H
 temp EQU 502H
 var_i EQU 503H
 var_j EQU 504H
 var_k EQU 505H
 
 PSECT upc, class=CODE, reloc=2, abs
 
upc:
    ORG 000000H
    bra configuro	
 
    ORG 001000H    
kD100:    DB 73H, 50H, 77H, 39H, 00H, 00H, 00H, 00H;PRAC
    ORG 001100H
kD200:    DB 00H, 00H, 00H, 00H, 78H, 06H, 39H, 77H;TICA
    ORG 001200H    
kD101:    DB 79H, 38H, 79H, 39H, 00H, 00H, 00H, 00H;ELEC
    ORG 001300H
kD201:    DB 00H, 00H, 00H, 00H, 78H, 50H, 3FH, 54H;TRON
    ORG 001400H    
kD110:    DB 76H, 79H, 39H, 77H, 00H, 00H, 00H, 00H;MECA
    ORG 001500H
kD210:    DB 00H, 00H, 00H, 00H, 78H, 50H, 3FH, 54H;TRON
    ORG 001600H    
kD111:    DB 3EH, 73H, 39H, 00H, 00H, 00H, 00H, 00H;UPC
    ORG 001700H
kD211:    DB 00H, 00H, 00H, 00H, 5BH, 3FH, 5BH, 66H;2024
    
    ORG 000100H
configuro:
    movlb 0H
    movlw 60H
    movwf OSCCON1, 1
    movlw 02H
    movwf OSCFRQ, 1
    movlw 40H
    movwf OSCEN, 1
    
    ;PUERTO B Y D COMO SALIDAS
    movlb 4H
    movlw 00H
    movwf TRISD, 1
    movwf ANSELD, 1
    movwf TRISB, 1
    movwf ANSELB, 1
    ;E0 Y E1 COMO ENTRADAS
    bsf TRISE, 0, 1
    bcf ANSELE, 0, 1
    bsf TRISE, 1, 1
    bcf ANSELE, 1, 1
    ;F[3:0] SALIDAS PARA MULTIPLEXAJE
    movlw 0xF0H
    movwf TRISF, 1
    movwf ANSELF, 1
    ;VARIABLES I Y J EN CERO   
    movlb 5H
    clrf i, 1
    clrf j, 1
    
inicio:
    movlb 5H
    movlw 8
    cpfseq i, 1;I==8?
    bra evalj; NO
    clrf i, 1; SI, I=0
    bra evalj
evalj:
    movlw 4
    cpfseq j, 1;J==4?
    bra multiplexaje;NO
    clrf j, 1;SI, I=0
    bra multiplexaje   
    
multiplexaje:
    movlb 5H
    movlw 1<<j
    movlb 4H
    movwf LATF, 1
    movlw 3
    andwf PORTE, 0, 1
    movlb 5H
    movwf temp, 1
    movlw 0
    cpfseq temp, 1; E[1:0] == 00?
    bra c1
    bra cero
c1:
    movlw 1
    cpfseq temp, 1; E[1:0] == 01?
    bra c2
    bra uno
c2:
    movlw 2
    cpfseq temp, 1; E[1:0] == 10?
    bra c3
    bra dos
c3:
    movlw 3
    cpfseq temp, 1; E[1:0] == 11?
    bra delaay
    bra tres
delaay:
    call repeticua
    incf i, 1, 1
    incf j, 1, 1
    bra inicio
    
cero:
    movlb 4H
    movlw HIGH kD100
    movwf TBLPTRH, 1
    movlw LOW kD100
    movlb 5H
    addwf i, 0, 1
    movlb 4H
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATD
    movlw HIGH kD200
    movwf TBLPTRH, 1
    movlw LOW kD200
    movlb 5H
    addwf i, 0, 1
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATB    
    bra inicio
    
uno:
    movlb 4H
    movlw HIGH kD101
    movwf TBLPTRH, 1
    movlw LOW kD101
    movlb 5H
    addwf i, 0, 1
    movlb 4H
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATD
    movlw HIGH kD201
    movwf TBLPTRH, 1
    movlw LOW kD201
    movlb 5H
    addwf i, 0, 1
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATB    
    bra inicio
    
dos:
    movlb 4H
    movlw HIGH kD110
    movwf TBLPTRH, 1
    movlw LOW kD110
    movlb 5H
    addwf i, 0, 1
    movlb 4H
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATD
    movlw HIGH kD210
    movwf TBLPTRH, 1
    movlw LOW kD210
    movlb 5H
    addwf i, 0, 1
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATB    
    bra inicio    
    
tres:  
    movlb 4H
    movlw HIGH kD111
    movwf TBLPTRH, 1
    movlw LOW kD111
    movlb 5H
    addwf i, 0, 1
    movlb 4H
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATD
    movlw HIGH kD211
    movwf TBLPTRH, 1
    movlw LOW kD211
    movlb 5H
    addwf i, 0, 1
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATB    
    bra inicio       

repeticua:   
    movlb 05H
    movlw 20    
    movwf var_i, 0
otro1:
    call bucle1		;Salto a subrutina
    decfsz var_i, 1, 0
    goto otro1
    return

bucle1:
    movlw 20
    movwf var_j, 0
otro2:
    call bucle2		;Salto a subrutina
    decfsz var_j, 1, 0
    goto otro2
    return
    
bucle2:
    movlw 20
    movwf var_k, 0
otro3:
    nop			
    decfsz var_k, 1, 0
    goto otro3
    return      

end    








