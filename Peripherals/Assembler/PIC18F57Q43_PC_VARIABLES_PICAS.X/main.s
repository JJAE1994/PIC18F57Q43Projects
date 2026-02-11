    PROCESSOR 18F57Q43			    ;Se Define el PIC
    #include "cabecera.inc"		

    PSECT code, reloc=2, abs		    ;reloc=2 (gamma alta) delta=2 (gamma media y baja)
    cuenta	EQU 20H
    i   	EQU 21H
    veces       EQU 22H
    impar       EQU 23H
    temp        EQU 24H
    var_i	EQU 25H
    var_j	EQU 26H
    var_k	EQU 27H 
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
    movlb 4H
    movlw 00H
    movwf TRISB, 1
    movwf ANSELB, 1
    movwf TRISD, 1
    movwf ANSELD, 1     
    bsf	    TRISA,0, 1
    bcf	    ANSELA,0, 1
    bsf	    TRISA,1, 1
    bcf	    ANSELA,1, 1
    clrf LATB, 1
    movlw 7FH
    movwf LATD, 1
    clrf cuenta, 0
    clrf i, 0
    clrf veces, 0

inicio:
    movlw 3FH
    movwf LATD, 1
    btfsc PORTA, 1, 1
    bra logica
    btfss PORTA, 0, 1 
    bra inicio
esperar_soltado:
    btfsc PORTA, 0, 1
    bra esperar_soltado    
    incf veces, 1, 0    
    bra inicio
    
logica:
    movf i, 0, 0
    movwf LATB, 1
    movf veces, 0, 0
    cpfseq i, 0
    bra cuentaimpares
    clrf i, 0
    clrf veces, 0
    bra inicio

cuentaimpares:
    movf cuenta, 0, 0
    addwf cuenta, 0, 0
    movwf impar, 0
    incf impar, 0, 0
    call TABLA_PC
    movwf LATD, 1
    call repeticua    
    incf cuenta, 1, 0
    movlw 5
    cpfseq cuenta, 0
    bra logica
    clrf cuenta, 0
    incf i, 1, 0
    bra logica

aumentarcuenta:
    incf cuenta, 1, 0
    bra logica
    
TABLA_PC:
    movwf temp, 0
    addwf temp, 0, 0
    addwf PCL, 1, 1;PCL = PCL + W
    retlw 0x3F
    retlw 0x06
    retlw 0x5B
    retlw 0x4F
    retlw 0x66
    retlw 0x6D
    retlw 0x7D
    retlw 0x07
    retlw 0x7F
    retlw 0x67
          
repeticua:   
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