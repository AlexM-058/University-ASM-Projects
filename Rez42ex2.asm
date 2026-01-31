.model small
.stack 
.data

Nr1 dw 0AF3h ; 2803

.code
start:
mov ax, @data
mov ds,ax

;Pregatire impartire
mov ax, Nr1
mov bx,10
mov cx, 0

;Impartire
et1:
mov dx,0
 div bx
 push dx
 inc cx
 cmp ax,0
 jne et1 

;Print
mov ah,02h	; pntru afisare folosim intreruperi , o bucata de cod scrisa si salvata , iar adresa primei intrsuctiuni,
et2:
pop dx		;o sa o ggasim intr un ivt 02h asisearza un caracter 01 citest un caracter si 09 rinteaza un sir de caractere
add dl,'0'	;trebuie sa adaugam 30 ca este ocdul ascii a lui 0 ca sa afisam numarul nu codul ascii al nuamrului putem folosi 30h sau '0'
int 21h		; 02h in ah afiseaza ca se afla in dl in asci
loop et2

;Final
mov ah,4ch
int 21h
end start
