.model small
.stack 100
.data 
Nr1 dd 145A789Fh
Nr2 dd 92457ABCh

CarryFlag db 0
.code
start:
    mov ax, @data
    mov ds, ax
    mov ax, word ptr [Nr1]
    mov bx, word ptr  [Nr1+2]
    mov cx, word ptr [Nr2]
    mov dx, word ptr [Nr2+2]
    add ax,cx
    adc bx,dx
    mov word ptr [Nr1], ax
    mov word ptr [Nr1+2], bx


    mov ah, 4ch
    int 21h
    end start