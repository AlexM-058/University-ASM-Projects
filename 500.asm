; comenzi speciale pentru stringuri :
;MOVSB, MOVSW - muta un byte sau un word de la sursa la destinatie es:di <- ds:si
;CMPSB, CMPSW - compara byte sau word intre sursa si destinatie ds:si si es:di
;SCASB, SCASW - cauta un byte sau word in sirul de caractere es:di cu valoarea din al
;LODSB, LODSW - incarca un byte sau word din sirul de caractere ds:si in al
;STOSB, STOSW - stocheaza un byte sau word din al in sirul de caractere es:di
;REP, REPE, REPZ, REPNE, REPNZ - prefixe care se folosesc cu instructiunile de mai sus pentru a repeta operatia cx ori sau pana la gasirea unui caracter
;Program care copiaza un sir in alt sir

.model small
.stack 100h
.data 
    sir1 db 'Aceasta este o propozitie.', 0
    size equ $ - sir1
    sir2 db 27 dup(?), 0
    adresa dw ?
.code
Start:
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
    
    MOV AX, OFFSET sir1
    MOV SI , AX
    MOV BX, OFFSET sir2
    mov di, bx ; salvam adresa de inceput a sir2 in adresa
    cld
    mov cx, size
    REP movsb 
    
    mov ax, offset sir2
    mov si, ax
    cld
    
    next:
     lodsb
     cmp al, 0
     je fin
     mov ah , 02h
     mov dl, al
     int 21h
     jmp next
     
     fin:
     mov ah, 4ch
     int 21h
     END START


    
