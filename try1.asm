.MODEL SMALL
.STACK 100h

.DATA
sir DB 'Acest sir va fi copiat!$'
char db 'v'
size equ $-sir
.CODE
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
    CLD
    LEA DI, sir
    MOV AL, char
    MOV CX, size
    REPNE SCASB
    MOV BX, size
    SUB BX, CX

    MOV AH , 02H
    MOV DL, BL
    ADD DL, '0'

    INT 21H


    MOV AH, 4Ch
    INT 21h

END
