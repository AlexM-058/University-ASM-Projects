.model small
.stack 100h
.data 
    nr dd 145A789Fh
    sir db "numarul de biti 1 este: $"
.code 
start :
mov ax,@Data
mov ds,ax

mov ax,word ptr [nr]

mov cx, 0
et1:
    shl ax, 1
    adc cx, 0
    cmp ax, 0
    jne et1
mov ax, word ptr [nr +2]
et2:
shl ax, 1
adc cx, 0
cmp ax, 0
jne et2

mov dx,offset sir
mov ah,09h
int 21h

mov ax, cx
mov bx, 10
mov cx,0    
et3:
    xor dx,dx
    div bx
    push dx
    inc cx
    or ax, ax
    jnz et3
et4:
    pop dx
    add dl,'0'
    mov ah,02h
    int 21h
    loop et4

    mov ah,4ch
    int 21h
end start