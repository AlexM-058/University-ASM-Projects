.model small
.stack 100h
.data
    sir1 db 'sssssstsetsstestsssssss', 0
    len1 equ $-sir1
    str1 db 'test',0
    msg_gasit db 'Gasit la index: $'
    msg_nu    db 'Nu a fost gasit.$'
.code 
afis proc near 
 
 mov cx,0
 mov bx, 10
 et2:
 xor dx,dx
 div bx
 push dx
 inc cx
 cmp ax, 0
  jne et2
  et3:
  pop dx
  add dl, '0'
  mov ah, 02h   
  int 21h
  loop et3
  ret 
  endp afis
START:
MOV AX,@data
MOV DS,AX
MOV ES,AX

MOV SI, OFFSET sir1
mov bx, 0 

search:
mov al, [si]
cmp al, 0
je not_found

push si
mov di, offset str1

et1:
mov ah, [di]
cmp ah, 0
je found

mov al, [si]
cmp al, ah
jne not_equal
INC SI
INC DI
jmp et1
not_equal:
pop si
INC SI
inc bx
jmp search

found:
pop si
; dec si
sub si, offset sir1
mov ah, 09h
mov dx, offset msg_gasit
int 21h
mov ax, si
call afis
jmp fin

not_found:
    mov ah,09h
    mov dx, offset msg_nu
    int 21h
fin:
    mov ah,4ch
    int 21h

END START