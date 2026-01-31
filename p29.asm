.model small
.stack 100
.data
	rez dw ?                                           ;2B
	rez1 db 10 dup(0CEh)                               ;10B
	rez2 db 0                                           ;1B 
	rez3 dw 0FFFFH                                           ;2B
	rez4 dw 3                                           ;2B
	rez5 dw 28                                           ;2B
	rez6 dw 2                                           ;2B
	rez7 dw 6                                            ;2B
	rez8 dw 33                                           ;2B
	rez9 dw 321                                           ;2B
	rez10 dw 0                                           ;2B
	rez11 dw 0                                           ;2B
	rez12 dw 031h                                           ;2B
	rez13 dw 0                                           ;2B
	rez14 dw 031h                                           ;2B
	rezSize equ $-rez ; Pe scurt: $ înseamnă "aici", iar rez este "începutul". Diferența lor dă lungimea totală a blocului de date definit anterior.
	;TOTAL REZ = 37
	v1 dw 04293h                                            ;2B
	v2 dw 054ECh                                           ;2B
	v3 dw 09DD4h                                           ;2B
	v4 dw 0456Fh                                           ;2B // PANA AICI AVEM 45
	v5 dw 0456Fh
	
	tab dd v1, v2, v3, v4, v5
	adresa dd rez1 ; salveaza adresa de la inceputul sirului 
    
	
	text db 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'

	tabel db 033h, 09Eh, 0F3h,0, 0D3h

	tabel2 db 033h, 09Eh, 0F3h, 0E5h, 0D3h

	table5 dw  04DDDh, 0D0FAh, 09BF3h, 0956Ah, 0E525h,04DDDh
	sir db 'ABC',6,9,11,42,9,0FFh,-3,0,'ABCD'
	lengthSir equ $-sir
	alfa struc
		a1 db ?
		a2 db 15Q
		a3 dw 0008Fh
	alfa ends
	tabx alfa 4 dup (<08Eh, , 08646h>)
	dest db 10 dup(?)
	;skip 
	filename db 'P29.txt',0 ; adugam P29.txt in memorie si 0 la final sa stim unde se termina sirul 
	handler dw ?
	space db ' ' 
	;end skip
.code
salvareInFisier proc 
        ;CREATE FILE.
		  mov  ah, 3ch ;functia dos pentru creeare unui Fisier
		  mov  cx, 0 ; atributil fisierului 
		  mov  dx, offset filename ;adresa sirului cu numele disierului
		  int  21h  ; apelarea dos

		;PRESERVE FILE HANDLER RETURNED.
		  mov  handler, ax ; este id ul fisierului creeat , modalitatea de a  manipula fisierul 

		;WRITE STRING.
		  mov  ah, 40h ; functia dos pentru scriere in fisier 
		  mov  bx, handler ; aducem id ul fisierului 

		  ;REZ
		  mov  cx, rezSize  ; aici avem numarul de bytes de scris in fisier 
		  mov  dx, offset rez ; adresa de inceput a datelor de scris in fiseir
		  int  21h 
		  
		  ;CLOSE FILE (OR DATA WILL BE LOST).
		  mov  ah, 3eh ; functia DOS pentru inchiderea fisierului 
		  mov  bx, handler ; id ul fisierului care vrem sa l inchidem 
		  int  21h 
    ret
salvareInFisier endp 

start:
		mov ax, @data
		mov ds, ax
		mov es, ax
		
		;REZ
		mov bx, 12
		les di, tab[bx]
        ;----------------------------------------------------------
; tab dd v1, v2, v3, v4, v5
; - tab este un vector de pointeri (fiecare dd = 4 bytes)
; - tab[0] = adresa lui v1, tab[4] = adresa lui v2, ..., tab[12] = adresa lui v4
; - BX în [tab + BX] este offset în BYTES
; - LES DI, tab[bx] încarcă ES:DI cu adresa elementului corespunzător
; - Nu se încarcă valoarea efectivă a v4, ci doar adresa lui
;----------------------------------------------------------
		mov cx, [di - 7]
        ; mov cx, [di - 7]
; -> citește 2 bytes de la adresa (DI - 7)
; -> pune valoarea respectivă în CX
; -> nu modifică v4 și nu scade 7 din valoarea lui v4 DECI IN CX VA FI 9300H


		mov si, -3 ; SI = -3
		mov bx, 4  ; BX = 4
		mov ax, word ptr table5[bx+si] ; se incepe de la adresa tabel5 +4 - 3 si ajunem la adresa 1 din tabel care inglobeaza FA4dh
		or ax, cx ; se face un sau logic intre ax si cx si avem asa :
        ;-----------------------------------
        ; High byte (FA) este combinat cu 93 folosind OR -> devine FB
        ; Low byte (4D) este combinat cu 00 folosind OR -> rămâne 4D

        ;-----------------------------------
		mov rez, ax ; deci in ax o sa avem FB4Dh    
		;endRez
		
		;rez1
		CLD ; seteaza Direction flag la 0 pentru a incrementa SI si DI in operatiile de string
        lds di, adresa ; adresa tine adresa de la inceputul sirului in rez1 , iar cu lds incarcam DS:DI cu adresa respectiva
		add di, 4 ; incrementam cu 4 di 
		lea si, text ; pointeaza la primul caracter din text
		mov al, text[6] ; incarcam caracterul de pe pozitia 7 in al  // care este g
		mov cx, 5
		rep stosb
		;endRez1
		;text db 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
       ; ================== rez1 ==================
; 1️⃣ Liniile cu DI: SETEAZĂ DESTINAȚIA
;    lds di, adresa  ; DI = offset + DS = segment → începutul vectorului rez1
;    add di, 4       ; sari peste primii 4 bytes → scriem începând cu al 5-lea element
;
; 2️⃣ Linia cu SI: PĂCĂLEALĂ
;    lea si, text    ; SI este ignorat de STOSB, doar profesorul te induce în eroare
;
; 3️⃣ Execuția efectivă:
;    mov al, text[6] ; AL = caracterul 7 din text ('G')
;    mov cx, 5       ; repetă 5 ori
;    rep stosb       ; scrie AL în [DS:DI], incrementând DI
 ; ==========================================


		;Rez2 
		mov bh, -9
		mov ah, -4
		mov cl, 15
		cmp bh, ah
		jg etx1
			mov ch, ah
			neg ch
			jmp sf
		etx1: mov ch, bh
		sf: cmp ch, cl
		ja etx2
			or ch, 1 ; salveaza in ch rezultatul care esste 5 
			mov rez2, ch ; adaugam in rez2 rezultatul ch = 5
			jmp sf2
		add cl, cl
		etx2: mov rez2, cl
		sf2: nop ; doar avamnsam program counter ul 
		;endRez2

		;Rez3
		mov ax, 0590Eh
		mov dx, 0
		mov bx, 10h
		mul bl ; deoarecec mul bl , bl este pe 8biti inmultirea se face ax = al * bl
            ; ax este egal cu : 00E0h
		mov cx, ax ; cx = 00e0h
		mov ax, 0590Eh  ; ax = 590Eh
		mov dx, 0 ; dx = 0
		mov bx, 10h ; bx = 10h
		imul bl ; imul bl face inmultirea semnata , deci ax = al * bl
            ; ax este egal cu : 00E0h la fel ca si in cazul anterior
		add ax, cx ; ax = 00E0h + 00E0h = 01C0h
		mov rez3, ax ; in rez3 o sa avem 01C0h
		;endRez3

		;Rez4
		masca equ   01101011b ; creem o constanta cu numarul binar dat care este : 107
		mov al,     10110101b ; in al adaugam numarul binar dat care este : 181
		CBW ; extine al in ax si il transforma in ffb5h
		xor al, masca ; al ajune la 11011110b  care este = 222
		sub ah, -1 ;transfromam ma ah din ff in 00 
		and ah, al ; ah devine 00h
		mov rez4, ax ; in rez4 vom avea 00deh
		;endRez4

		;startRez5
		mov cx, 07B7Ah ;
		mov dx, 06BD3h;
		push cx
		push dx
		mov bp, sp
		push cx
		mov ax, 05FA6h
		mov byte ptr [bp-1], al ; - ESTTE SUB BASE POINTER CATRE SP
		mov byte ptr [bp+1], ah ; + ESTE PESTE BASE POINTER
		pop ax ; AX VA FI EGAL CU CX  ADICA A67A
		mov rez5, ax ; VOM PUEN IN  REZ5 A67A
		pop ax ; GOLIM STIVA
		pop ax ; GOLIM STIVA
		;endRez5
		
		;startRez6
		mov ax, 0305h 
		mov bx, 0308h
		add ax, bx 
		aaa ; vom avea 0703;
		mov rez6, ax
		;endRez6
		
		;startRez7
       ; text db 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'

		CLC ; clear carry cf=0
		mov cx, 4
		mov si, offset text
		add si, 3 
		print:	
				adc si, 1 
				loop print 
		mov ax, word ptr ds:[si] ; deci ce face , adaugam 2 bytes dupa offsetul nostru in situatia noastra ed 7 deci incepem de la pozitia 7 si 8 care sunt H si I
		mov rez7, ax ; deci aici avem codurile ascii de la  H si I in ax CA VAL ASCII
		;endRez7
		
		;startRez8
		mov ax, 066h
		mov bx, 086h
		add ax, bx ; AX = 0ECH
		daa ; ec = 152 si ca sa ajungem la asta o sa adaugam 60h la AL si il ducem in carry flag pe 1 :
        ; deci ax = 0052h   
		SBB ax, 1 ; scadem 1 + carry ul deci ajungem la 0050h
		mov rez8, ax
		;endRez8
		
		;startRez9 - STC Set carry flag => CF = 1
		STC
		mov bl, 00001100b
		rcl bl, 3 ; adaugam cary ul pe bitul 0 si facem un shift la stanga cu 3
        ; bl =  0011 0100b
		mov bh, -1
        ;bh = 1111 1111b
		mov rez9, bx ;bx = 1111 1111 0110 0100 b = FF64h
		;endRez9
		; tabx alfa 4 dup (<08Eh, , 08646h>)
		;rez10
		mov	al, tabx[2].a2 ;a2 default are in el 15q
		mov	ah, tabx[1].a1 ; 08Eh
		mov rez10, ax ;  ax = 8E0Dh
		
		;rez11
    ;     sir db 'ABC',6,9,11,42,9,0FFh,-3,0,'ABCD'
	; lengthSir equ $-sir
		lea di, sir
		mov cx, lengthSir
		add di, cx
		std ; face citirea de la dreapta la stanga 
		mov al,11
		repne scasb ; se opreste cand gaseste ce in sir ce se afla in ax adica 11
		mov si,di ; punemi in sip pozitia curenta din di
		LODSW ; citim 2 bytes de la adresa ds:si in ax si incrementam si cu 2 adica in sivafi 11=0bh si 42 =2ah
		mov rez11, ax ; in rez11 o sa avem 2ah0bh
		;endRez11

		;rez12
    ;     tabel db 033h, 09Eh, 0F3h,0, 0D3h

	; tabel2 db 033h, 09Eh, 0F3h, 0E5h, 0D3h
		cld ;cleard direction flag  df=0
		mov cx, 6 ;cx =6
		lea si, tabel ; mutam in si adresa de inceput a tabelului
		lea di, tabel2 ; mutam in di adresa de inceput a tabel2
		repe CMPSB ; se opreste la 2 deoarece am vizualizat 4 pozitii 
		neg cx ; cx = -2
		mov rez12, cx ; in rez12 o sa avem fffeH
        ;endRez12
		
		;rez13
		mov cx, 2
		mov ah, 10Q ; 10q = 8  0000 1000
		mov al, 00001101b ; al = 0Dh
		rol ax, 1 ; ax =0001 0000 0001 1010b = 101Ah
		rcl ax, cl; ax =0100 0000 0110 1000b = 4068h
		mov rez13, ax
		
		;rez14
		CLD ; clear direction flag df=0
        LEA SI, tabel ; tabel db 033h, 09Eh, 0F3h,0, 0D3h
		LEA DI, dest ;dest db 10 dup(?)
		MOV cx, 6
		BUCLA: 
			LODSB
			STOSB
			DEC CX
			JZ GATA
			TEST AL, AL
			JNZ BUCLA
		GATA:  ; copiaza pana cand gaseste 0 sau se termina cx
		mov ax, word ptr dest[1] ; adica 09Eh si 0F3h
		XCHG AX, rez14 ; deci in rez14 o sa avem 0F309Eh
        ;endRez14
				
		;ignore the rest
		call salvareInFisier
		mov ah, 4ch
		int 21h
end start


