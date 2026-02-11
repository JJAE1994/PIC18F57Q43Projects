
    PROCESSOR 18F57Q43
    #include "cabecera.inc"
    
    PSECT code, reloc=2, abs		    ;reloc=2 (gamma alta) delta=2 (gamma media y baja)
    ubg	EQU 20H
    dbg	EQU 21H
    ubc EQU 22H
    dbc EQU 23H
    R_VAR1 EQU 24H
    R_VAR2 EQU 25H
    R_VAR3 EQU 26 H 
    temp EQU 27H
    ORG	    00000H			    ;Vector de Reset
    goto    configuro
    
    ORG	    00100H			    ;Se inicia en la direccion 0x20H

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
    bsf	    TRISA, 0, 1
    bcf ANSELA, 0, 1
    bsf	    TRISA, 1, 1    
    bcf ANSELA, 1, 1    
    bcf	    TRISB,0, 1
    bcf	    TRISB,1, 1
    bcf	    TRISB,2, 1
    bcf	    TRISB,3, 1
    movlw   00H
    movwf ANSELB, 1
    movlw   00H
    movwf   TRISD, 1
    movlw   00H
    movwf ANSELD, 1
    clrf ubg, 0
    clrf dbg, 0
    clrf ubc, 0
    clrf dbc, 0
    bsf	    LATB,0, 1
    bcf	    LATB,1, 1
    bcf	    LATB,2, 1
    bcf	    LATB,3, 1
    movlw 0x7FH
    movwf LATD, 1
    
       
inicio:
    btfsc PORTA, 0, 1
    goto eval_A1
soltado_A0:
    btfss PORTA, 0, 1
    goto soltado_A0
    movlw 9
    subwf ubc, 0, 0
    btfsc STATUS, 2, 1
    goto incrementar_decena_chica
    incf ubc, 1, 0
    goto eval_A1
    
incrementar_decena_chica:
    clrf ubc, 0
    movlw 9
    subwf dbc, 0, 0
    btfsc STATUS, 2, 1
    goto reinicio_cuenta_chica
    incf dbc, 1, 0
    goto eval_A1
    
reinicio_cuenta_chica:
    clrf dbc, 0
    goto eval_A1
    
eval_A1:
    btfsc PORTA, 1, 1
    goto mostrar_displays 
soltado_A1:
    btfss PORTA, 1, 1
    goto soltado_A1
    movlw 9
    subwf ubg, 0, 0
    btfsc STATUS, 2, 1
    goto incrementar_decena_grande
    incf ubg, 1, 0
    goto mostrar_displays    

incrementar_decena_grande:
    clrf ubg, 0
    movlw 9
    subwf dbg, 0, 0
    btfsc STATUS, 2, 1
    goto reinicio_cuenta_grande
    incf dbg, 1, 0
    goto mostrar_displays 
    
reinicio_cuenta_grande:
    clrf dbg, 0
    goto mostrar_displays
    
mostrar_displays:
    movf dbg, 0, 0
    call TABLA_PC
    movwf LATD, 1
    bsf	    LATB,0, 1
    bcf	    LATB,1, 1
    bcf	    LATB,2, 1
    bcf	    LATB,3, 1     
    call RET_ms
    
    movf ubg, 0, 0
    call TABLA_PC
    movwf LATD, 1
    bcf	    LATB,0, 1
    bsf	    LATB,1, 1
    bcf	    LATB,2, 1
    bcf	    LATB,3, 1
    call RET_ms
    
    movf dbc, 0, 0
    call TABLA_PC
    movwf LATD, 1
    bcf	    LATB,0, 1
    bcf	    LATB,1, 1
    bsf	    LATB,2, 1
    bcf	    LATB,3, 1
    call RET_ms
    
    movf ubc, 0, 0
    call TABLA_PC
    movwf LATD, 1
    bcf	    LATB,0, 1
    bcf	    LATB,1, 1
    bcf	    LATB,2, 1
    bsf	    LATB,3, 1
    call RET_ms
    goto inicio
    
    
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
    
    
RET_ms:
	MOVLW 5
	MOVWF R_VAR1, 0

LAZO_RE1:	
	MOVLW 250
	MOVWF R_VAR2, 0

LAZO_RE2:	
	MOVLW 4
	MOVWF R_VAR3, 0

LAZO_RE3:
	NOP
	DECFSZ R_VAR3, 1, 0
	GOTO LAZO_RE3
	DECFSZ R_VAR2, 1, 0
	GOTO LAZO_RE2
	DECFSZ R_VAR1, 1, 0
	GOTO LAZO_RE1
	RETURN
END

