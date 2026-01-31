.MODEL SMALL
.STACK 100h

.DATA
sir DB 'Acest sir va fi copiat!$'
copie DB 25 DUP(?) 
size equ $-sir
.CODE
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
    CLD
    LEA SI, sir
    LEA DI, copie
    MOV CX, size

    REP MOVSB


    MOV AH, 09h
    LEA DX, copie
    INT 21h

    MOV AH, 4Ch
    INT 21h

END
