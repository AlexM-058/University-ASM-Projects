;cautarea unui caracter intr un sir de cractere 
.model small
.stack 100h
.data
    sir db 'ssssssssssssssssdsssss', 0
    len equ $-sir
    char db 'd'
    nah db 'Caracterul nu a fost gasit',0
    sir2 db 'Caracterul a fost gasit la pozitia: $'
.code
afis proc near 
 
 mov ax, di
 mov bx, 10
mov cx, 0 
 r:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne r 
    p:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop p  
    ret
 
 endp afis
start:
mov ax,@data
mov ds,ax
mov es,ax

mov di, offset sir
mov al, char
mov cx , len
REPNE SCASB
jne not_found

dec di
sub di, offset sir

mov ah, 09h
mov dx, offset sir2
int 21h
call afis
jmp fin

not_found:
    mov ah,09h
    mov dx, offset nah
    int 21h

fin:
    mov ah,4ch
    int 21h
    end start