.model small
.stack 100h

.data
nr      dw 9
msg     db '0 1$', 20 dup(0)  ; text + terminator + buffer pentru numere
buffer  db 6 dup(0)                        ; buffer temporar pentru conversie
num1    dw 1
num2    dw 0
count dw  ?  

.code
fibonaci proc near 
push ax
push bx
push cx
push dx
mov ax , nr
mov count , ax

fibonaci_loop :
cmp count, 0 
je gata 
mov ax, num1
mov dx, ax
mov bx, num2
add ax,bx
mov num1, ax
mov num2, dx
dec count
call near ptr add_number
jmp fibonaci_loop

gata :
    pop dx         
    pop cx
    pop bx
    pop ax
ret
fibonaci endp
add_number proc near
push ax         ; Salvam contextul pentru IZOLARE
    push bx
    push cx
    push dx
    push si
    push di
    ; gasim sfarsitul stringului (terminator $)
find_loop:
    cmp byte ptr [si], '$'
    je check_space
    inc si
    jmp find_loop

check_space:
   
     mov byte ptr [si], ' '
    ; daca nu e primul numar, punem spatiu
    cmp si, offset msg; dupa 'Teste de scriere' (lungime text)
    jbe no_space
    inc si
no_space:

    lea di, buffer
    mov cx, 0
    mov bp, 10          ; baza pentru div

conv_loop:
    mov dx, 0
    xor dx,dx
    div bp
    add dl, '0'
    mov [di], dl
    inc di
    inc cx
    cmp ax, 0
    jne conv_loop

copy_back:
    dec di
    mov al, [di]
    mov [si], al
    inc si
    loop copy_back

    mov byte ptr [si], '$'   ; actualizam terminatorul
   pop di
   pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
add_number endp

afisString proc near
    mov ah, 09h
    lea dx, msg
    int 21h
    ret
afisString endp

start:
    mov ax, @data
    mov ds, ax

    lea si, msg
  
    call fibonaci 
    call afisString          

    mov ah, 4Ch
    int 21h
end start
