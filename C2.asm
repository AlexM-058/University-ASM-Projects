.Model small
.stack 100h
.Data
    msg1 db 10, 13, 'Scrie un numar pt. combinatii de n :$'
    msg2 db 10, 13, 'Si k ul: $'
    NR1 DW ?
    NR2 DW ?
    NR3  DW ?
    RESULT DW ?
    msg3 db 'Rezultatul este: $'
    NUMBUF DB 10 DUP(' '), '$'
.Code
Read PROC NEAR
XOR BX, BX 
MOV AH, 01H
INT 21h
SUB AL, '0'
MOV AH, 0
MOV BX, AX
RET 
Read ENDP

CMB PROC NEAR
;FRAC PENTRU PRIMUL NUMAR
MOV AX, [NR1]
MOV BX, [NR2]
SUB AX, BX
MOV [NR3], AX ; stocam n-k in NR3 
MOV CX, [NR1]
CALL FRAC
MOV  WORD PTR [NR1], AX
MOV  WORD PTR [NR1 + 2], DX ; stocam n! in NR1
;FRAC PENTRU AL DOILEA NUMAR
MOV CX, [NR2]
CALL FRAC
MOV WORD PTR [NR2], AX ; stocam k! in NR2
MOV WORD PTR [NR2 + 2], DX 
 MOV CX, [NR3]
 CALL FRAC

 MOV CX, AX
 MOV BX, DX ;ACI AVEM N-K FACTORIAL
  MOV AX, WORD PTR [NR2]
  MOV DX, WORD PTR [NR2 + 2] ; AICI ESTE K FACTORIAL
  

; ACUM ACE N-K FACTIRIAN IN DX:AX SI TREBUIE SA O INMULTUM CU K! DECIFOLOSIM BX DI CX
 
 MOV BX, AX ; stocam (n-k)! in BX
;  MOV BX, [NR1] ; n!
 MOV AX, [NR2] ; k!
MUL BX
MOV BX, AX
MOV AX, [NR1] ; n!
DIV BX
MOV AX, AX ; C(n,k) = n! / (k! * (n-k)!)
MOV [RESULT], AX

RET
CMB ENDP

FRAC PROC NEAR

XOR AX,AX
MOV AX, 1
FRAC1 :
MUL CX
LOOP FRAC1
RET
FRAC ENDP

DYS PROC NEAR
LEA dx, [msg3]
MOV AH, 09H
INT 21H
MOV AX, [RESULT]
CALL PRINTNUM
RET
DYS ENDP

PRINTNUM PROC NEAR
    ; Curatam bufferul inainte (optional dar recomandat)
    
    LEA DI, NUMBUF+9 ; Mergem la sfarsitul zonei de cifre (fara $)
    MOV CX, 10       ; Baza 10
    
    CMP AX, 0
    JNE PRNIT_LOOP
    
    ; Daca numarul e 0
    MOV BYTE PTR [DI], '0'
    JMP PRNIT_DISPLAY

PRNIT_LOOP:
    XOR DX, DX      ; Curatam DX pt impartire
    DIV CX          ; AX = Cat, DX = Rest (cifra)
    ADD DL, '0'     ; Conversie in ASCII
    MOV [DI], DL    ; Punem cifra in buffer
    DEC DI          ; Mergem spre stanga
    CMP AX, 0       ; Mai avem cifre?
    JNE PRNIT_LOOP
    
    INC DI          ; Ajustam DI sa arate spre prima cifra (nu spatiul gol dinainte)

PRNIT_DISPLAY:
    MOV DX, DI      ; Incarcam adresa de start a cifrelor
    MOV AH, 09H     ; Functia de afisare SIR
    INT 21H
    RET
PRINTNUM ENDP

Start:
    ; Initialize data segment
    mov ax, @data
    mov ds, ax

    ; Display FIRST message
    lea dx, msg1
    mov ah, 09h
    int 21h

 call Read
 MOV [NR1], BX
 
 lea dx, [msg2]
 mov ah, 09h
 int 21h
 
    call Read
    mov [NR2], BX
    ; Calculate combinations C(n, k)
    MOV AX, [NR1]
    MOV BX, [NR2]
    CALL CMB
;DISPLAY RESULT FOLOSIND CALL 
    CALL NEAR PTR DYS
   
    ; Exit program
    mov ah, 4Ch
    int 21h
End Start