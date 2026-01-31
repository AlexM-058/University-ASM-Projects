.model small
.stack 100
.data
tabel db 1, 2, 3, 4, 5, 10 dup(?)
tabell dw 1, 2, 3, 124, 12
tabel2 dd 1, 2, 1234H
tabel3 dq 1, 2, 12345678H
tabel4 dt 1, 2,, 1234567890H
.code
start:
mov ax, @data
mov ds, ax
mov ax, 14h
mov ax, 14
mov al, tabel
mov al, tabel [1]
mov ax, word ptr tabel
mov ax, word ptr tabel [2]

mov bx, offset tabel

mov al, [bx+1]

mov al, [bx]

mov bx, 5
mov al, tabel [bx]

mov si, 1
mov al, [bx] [si]

mov si, 6
mov byte ptr [bx] [si], 2

mov bp, offset tabel
mov al, [bp]

mov byte ptr ds: [bp] [si] [1], 7
mov word ptr ds: [bp] [si] [1], 19H

mov ah, 4ch
int 21h
end start