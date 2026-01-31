;2 la puterea n folosind recursivitatea 
.model small
.stack 100h
.data 
        n dw 14
        n2 dw 8
        sir db ' 2 la 12 este : $'
        REZ DW ?
        SIR2 DB 13, 10,'Recursivitate pana la 6 este : $'
        z dw ?
.code 
rec proc near
    cmp ax, 0
    je fin
    push ax
    dec ax
    call rec
    pop bx
    add ax, ax
    ret
fin:
    mov ax, 1
    ret
rec endp
aifs proc near
mov bx, 10
MOV CX, 0 
ET1:
XOR DX,dx
DIV BX
PUSH DX
INC CX 
CMP AX,0
JNZ ET1
ET2:
POP DX 
ADD DL, '0'
MOV AH, 02h
INT 21h
LOOP ET2
ret 
endp aifs

rec_f proc near 
cmp ax, 0
je fin_f
push ax
dec ax
call rec_f
pop bx
mul bx
ret

fin_f:
mov ax, 1
ret
endp rec_f
START:
mov ax, @data
mov ds, ax  
mov ax, n
call rec
mov REZ, ax
mov dx, offset sir
mov ah, 09h
INT 21h

mov ax, REZ
call aifs

mov ax,[n2]
call rec_f
mov z, ax
mov dx, offset SIR2
mov ah, 09h
INT 21H
mov ax, z
call aifs

MOV AH ,4CH
INT 21H

END START