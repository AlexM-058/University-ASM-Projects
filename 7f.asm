;fibonacii recusrsiv

.model small
.stack 100h
.data 
    n dw 7
    sir db 'al 7 lea element este : $'
    rez dw ?
.code
rec proc near
cmp ax, 0
je fin
cmp ax, 1
je fin

push ax
dec ax
call rec

pop bx
push ax

mov ax, bx
sub ax, 2

call rec

pop dx
add ax, dx
ret

fin:
mov ax, 1
ret

rec endp



Start:

mov ax, @data
mov ds, ax

mov ax, [n]
call rec
mov [rez], ax
mov dx, offset sir
mov ah,09h
int 21h 
mov ax, [rez]
mov bx , 10
mov cx, 0
et1: 
    mov dx,0
    div bx
    push dx
    inc cx
    cmp ax,0
    jne et1
et2:
    pop dx 
    mov ah,02h
    add dl,'0'
    int 21h
    loop et2
    mov ah,4ch
    int 21h    
end start
