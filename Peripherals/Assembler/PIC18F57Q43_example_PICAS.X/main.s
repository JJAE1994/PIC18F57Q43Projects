    PROCESSOR 18F57Q43
    #include "cabecera.inc"
    
    PSECT upcino, class=CODE, reloc=2, abs
upcino:
    ORG 000000H
    goto configuro
    
    ORG 000020H
configuro:
    movlb 0H
    movlw 60H
    movwf OSCCON1
    movlw 02H
    movwf OSCFRQ
    bsf OSCEN, 6
    movlb 4H
    bsf TRISB, 4
    bcf ANSELB, 4
    bsf WPUB, 4
    bcf TRISF, 3
    bcf ANSELF, 3
    
loop:
    btfss PORTB, 4
    goto nah
    bcf LATF, 3
    goto loop
nah:
    bsf LATF, 3
    goto loop
    end upcino
    


