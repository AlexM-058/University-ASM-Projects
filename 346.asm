;Sa se scrie un porgram care aduna 2 numere in format BCD imperechat 
;pentru impachetat(Packed BCD) avem urmatoarele comenzi utile :
;DAA-Decimal Adjust for Addition - DUPA ADUNARI 
;DAS-Decimal Adjust for Subtraction - DUPA SCADERI
;pentru neimpachetat (Unpacked BCD) avem urmatoarele comenzi utile:
;AAA-ASCII Adjust for Addition - DUPA ADUNARI
;AAS-ASCII Adjust for Subtraction - DUPA SCADERI
;AAM-ASCII Adjust for Multiplication - DUPA INMULTIRI
;AAD-ASCII Adjust for Division - DUPA IMPARTIRI
.MODEL SMALL
.STACK 100H
.DATA
  NR_BCD_1 dw 1985h
  NR_BCD_2 dw 2344h
  res dw ?
.CODE
START:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV Al,byte ptr [NR_BCD_1]
    MOV bl, byte ptr [NR_BCD_2]
    add al, bl
    DAA
    mov cl, al
    mov al, byte ptr [NR_BCD_1 + 1]
    mov bl, byte ptr [NR_BCD_2 + 1]
    Adc Al, Bl
    DAA
    mov ah,al
    mov al,cl
    mov  [res], AX
 
  
   mov bx, [res]
  mov al, bh ; ADUCEM PRIMI 2 BITI (HIGH BYTE)
and al, 0F0h ; STERGEM BITII DE JOS CA SA AVEM DOAR PRIMUL NUMAR BCD
shr al, 4
add al, '0'
mov dl, al
mov ah, 02h
int 21h

mov al, bh
and al, 0Fh ; STERGEM BITII DE SUS CA SA AVEM DOAR AL 2 LEA NUMAR BCD
add al, '0'
mov dl, al
mov ah, 02h
int 21h

mov al, bl
and al, 0F0h ; ADUCEM HIGH BYTE UL DIN LOW (LOW BYTE)
shr al, 4
add al, '0'
mov dl, al
mov ah, 02h
int 21h

mov al, bl
and al, 0Fh
add al, '0'
mov dl, al
mov ah, 02h
int 21h

 FIN:   MOV Ah, 4Ch
    int 21h

  END START