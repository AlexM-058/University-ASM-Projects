;factorialul unui numar
.model small
.stack 100h
.386
.data
    numar dw 10
    res dd ? ;3.628.800
.code

fact proc near
mov cx, [numar]
et1 :
    push cx
loop et1 

mov cx, [numar]
    mov eax, 1

et2:
    xor ebx, ebx
    pop bx
    mul ebx
    loop et2
    mov  dword ptr [res], eax
    ret
fact endp

afis proc near
    MOV BX, 10
    MOV CX, 0
    
    et3:
    mov ax, word ptr [res + 2]
    xor dx,dx
    MOV DX, 0

    div bx
    mov word ptr [res +2 ], ax
    

    mov ax, word ptr [res]
    div bx 
    push dx
    inc cx

    mov word ptr [res], ax
    or ax, word ptr [res + 2]
    
    jnz et3
    
    af:
    xor dx,dx
    mov ah , 02h
    pop dx
    add dl, '0'
    int 21h
    loop af
    ret 
afis endp
START:
    mov ax, @data
    mov ds,ax
    
    call fact
    call afis
    mov ah,4ch
    int 21h
    END START