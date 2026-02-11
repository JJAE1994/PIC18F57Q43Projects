 PROCESSOR 18F57Q43
 #include "cabecera.inc"
 
 var_cuenta_unid EQU 500H
 var_cuenta_dece EQU 501H

 
 PSECT upc, class=CODE, reloc=2, abs
 
upc:
    ORG 000000H
    bra configuro	
 
    ORG 001000H    
deco_7s:    DB 3FH, 06H, 5BH, 4FH, 66H, 6DH, 7DH, 07H, 7FH, 67H
    
    ORG 000100H
configuro:
    movlb 0H
    movlw 60H
    movwf OSCCON1, 1
    movlw 02H
    movwf OSCFRQ, 1
    movlw 40H
    movwf OSCEN, 1
    movlb 4H
    movlw 80H
    movwf TRISD, 1
    movwf ANSELD, 1
    movwf TRISB, 1
    movwf ANSELB, 1
    bsf TRISE, 0, 1
    bcf ANSELE, 0, 1
    bsf TRISE, 1, 1
    bcf ANSELE, 1, 1
    clrf  TBLPTRU, 1
    movlw 10H
    movwf TBLPTRH, 1
    clrf TBLPTRL, 1
    movlb 5H
    clrf var_cuenta_unid, 1
    clrf var_cuenta_dece, 1
    call imp_7s2x
    
inicio_conta:
    btfss PORTE, 1, 1
    bra otro
    movlb 5H
    clrf var_cuenta_unid, 1
    clrf var_cuenta_dece, 1
    call imp_7s2x 
    
otro:
    btfss PORTE, 0, 1
    bra inicio_conta
    movlb 5H
    movlw 9
    cpfseq var_cuenta_unid, 1
    bra no_es_nueve1
    clrf var_cuenta_unid, 1
    movlw 9
    cpfseq var_cuenta_dece, 1
    bra no_es_nueve2
    clrf var_cuenta_dece, 1
    bra siguiente
    
no_es_nueve1:
    incf var_cuenta_unid, 1, 1
    bra siguiente
    
no_es_nueve2:
    incf var_cuenta_dece, 1, 1
siguiente:
    call imp_7s2x
    btfsc PORTE, 0, 1
    bra $-2
    bra inicio_conta
    
imp_7s2x:
    movlb 5H
    movf var_cuenta_dece, 0, 1
    movlb 4H
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATD
    movlb 5H
    movf var_cuenta_unid, 0, 1
    movlb 4H
    movwf TBLPTRL, 1
    TBLRD*
    movff TABLAT, LATB
    return
end    








