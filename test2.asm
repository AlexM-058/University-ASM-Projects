.model small
.stack 512

.data
msg db 'Salut, aceasta este o afisare din memorie!$'

.code
start:
    ; inițializare segment date
    mov ax, @data
    mov ds, ax

    ; afișare mesaj
    mov ah, 09h      ; funcție DOS: afișează text terminat cu $
    lea dx, msg      ; DX = adresa mesajului
    int 21h

    ; terminare program
    mov ah, 4Ch
    int 21h

end start
