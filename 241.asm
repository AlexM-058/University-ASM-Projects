.model small
.stack 100
.data
   tabc db '0123456789ABCDEF'
   BUF dW 0
.code
afis_num PROC NEAR
 MOV AX, [BUF]
 MUL AX
 MOV CX , 0
 MOV DX,0 
 MOV BX, 10 
 SEP :
 MOV DX, 0
 DIV BX
 PUSH DX
 INC CX         ;DECI DIV IN BUFFER , FACEM AX :
 CMP AX,0
 JE AFS
JMP SEP
AFS:
  POP DX
  MOV DL, DL
   ADD DL, '0'
  MOV AH , 2
  INT 21H
  LOOP AFS
  RET 
afis_num ENDP
start: mov ax,@data
       mov ds,ax
       mov al,0                 ;inițializează AL
repet: mov bx,offset tabc       ;pune în BX adresa efectivă tabc
       push ax                  ;salvează AL în stivă
       xlat                     ;pune în AL octetul de la adresa efectivă [BX+AL]
       call afisare             ;apelul procedurii afisare
       pop ax
       inc al
       cmp al,10H
       ;se verifică dacă s-au afișat toate caracterele
       jz sfarsit
       jmp repet

afisare proc
    ;    PUSH AX
    MOV AH, 0
       mov dl,al
       ;pune în DL codul caracterului care trebuie afișat
       mov ah,2h
       ;funcția DOS pentru afișarea caracterului din DL
       int 21h
       mov dl,' '
       mov ah,2h
       int 21h
 call afis_num 
 INC [BUF]
  mov dl,' '
       mov ah,2h
       int 21h
         mov dl,' '
       mov ah,2h
       int 21h
       ret
afisare endp
sfarsit: mov  ax,4c00h
       ;funcția DOS de ieșire în sistemul de operare
       int 21h
end start