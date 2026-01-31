.MODEL SMALL
.STACK 100h

.DATA
sir DB 'Acest sir va fi copiat!$'
copie DB 25 DUP(?) 

.CODE
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
    CLD
    LEA SI, sir
    LEA DI, copie

parcurgere:
    LODSB 
    STOSB
    CMP AL, '$'
    JE final
    JMP parcurgere

final:
    MOV AH, 09h
    LEA DX, copie
    INT 21h

    MOV AH, 4Ch
    INT 21h

END
