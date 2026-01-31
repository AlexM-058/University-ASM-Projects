.MODEL SMALL
.STACK 100h
.DATA
    NR1 dd 145A789Fh 
   NR2 dd 92457ABCh
   NR2 DD 0H 
    RES dd ?
.CODE

AFIS PROC
    MOV BX, 10
    MOV CX, 0

ET1:

    ; --- PASUL 1: Prelucram partea de SUS (RES+2) ---
    MOV AX, WORD PTR [RES + 2] 
    XOR DX, DX                 
    DIV BX                     
    MOV WORD PTR [RES + 2], AX ; Salvam catul inapoi in High Word
                               ; DX are restul care se duce la pasul 2

    ; --- PASUL 2: Prelucram partea de JOS (RES) ---
    MOV AX, WORD PTR [RES]     
    DIV BX                     ; Imparte DX:AX la 10
    MOV WORD PTR [RES], AX     ; Salvam catul inapoi in Low Word

    ; --- PASUL 3: Salvam cifra unitatilor ---
    PUSH DX                    
    INC CX

    ; --- PASUL 4: Verificam daca tot numarul a ajuns 0 ---
    MOV AX, WORD PTR [RES]
    OR AX, WORD PTR [RES + 2]  ; Verificam daca AMBELE parti sunt 0
    
    ; *** CORECTIA CRITICA AICI: ***
    JNZ ET1                    ; Daca NU e zero, ne intoarcem la ET1 sa mai impartim o data!
                               ; Daca e zero, continuam in jos (spre afisare)

    ; --- PASUL 5: Afisarea (Aici ajungem doar cand numarul e 0) ---
PRINT_LOOP:
    POP DX
    MOV AH, 02h
    ADD DL, '0'
    INT 21h
    LOOP PRINT_LOOP            ; Decrementeaza CX si repeta pana se termina cifrele
    
    RET
AFIS ENDP

START:
    MOV AX, @DATA
    MOV DS, AX

    ; Adunarea (Corecta)
    MOV AX, WORD PTR [NR1]
    ADD AX, WORD PTR [NR2]
    MOV WORD PTR [RES], AX
    
    MOV AX, WORD PTR [NR1 + 2]
    ADC AX, WORD PTR [NR2 + 2]
    MOV WORD PTR [RES + 2], AX

    CALL AFIS
    
    MOV AH, 4Ch
    INT 21h
END START