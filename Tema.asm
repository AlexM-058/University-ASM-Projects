.model small 
.stack 512
.data

Nr dw  18h
Result dw ?
msg db 13,10, 'Valoarea este : $'

.code
mov ax, @data
mov ds,ax

mov ax,Nr
mov Result, ax
;Afisarea Mesajului
mov ah, 09h
lea dx, msg
int 21h

;Pregatire conversie
mov ax,Result
mov bx,10
mov cx,0

convertloop:
xor dx,dx
div bx
push dx
inc cx
cmp ax, 0
jne convertloop ;continuam oaab cand catul este 0 

;Afisarea cfrelor in ordine inversa 

printloop:
pop dx
add dl, '0'
mov ah , 02h
int 21h
loop printloop

;terminare program
mov ah, 4Ch
int 21h
end
