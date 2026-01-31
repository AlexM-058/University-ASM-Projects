.model small
.stack 100
.data
	rez dw ?
	rez1 db 10 dup(0CEh)
	rez2 db 0 
	rez3 dw 0FFFFH
	rez4 dw 3
	rez5 dw 28
	rez6 dw 2
	rez7 dw 6 
	rez8 dw 33
	rez9 dw 321
	rez10 dw 0
	rez11 dw 0
	rez12 dw 031h
	rez13 dw 0
	rez14 dw 031h
	rezSize equ $-rez
	
	v1 dw 04293h 
	v2 dw 054ECh
	v3 dw 09DD4h
	v4 dw 0456Fh
	v5 dw 0456Fh
	
	tab dd v1, v2, v3, v4, v5
	adresa dd rez1
	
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
    86
    46
    15
    8e
	tabx alfa 4 dup (<08Eh, , 08646h>)
	dest db 10 dup(?)
	;skip 
	filename db 'P29.txt',0 
	handler dw ?
	space db ' ' 
	;end skip
.code
salvareInFisier proc 
        ;CREATE FILE.
		  mov  ah, 3ch
		  mov  cx, 0
		  mov  dx, offset filename
		  int  21h  

		;PRESERVE FILE HANDLER RETURNED.
		  mov  handler, ax

		;WRITE STRING.
		  mov  ah, 40h
		  mov  bx, handler

		  ;REZ
		  mov  cx, rezSize  
		  mov  dx, offset rez
		  int  21h 
		  
		  ;CLOSE FILE (OR DATA WILL BE LOST).
		  mov  ah, 3eh
		  mov  bx, handler
		  int  21h 
    ret
salvareInFisier endp 

start:
		mov ax, @data
		mov ds, ax
		mov es, ax
		
		;REZ
		mov bx, 12 ; bx<-12
		les di, tab[bx] ; di<- adresa de offset tab +12 adresa lui v4
		mov cx, [di - 7] ;
		mov si, -3
		mov bx, 4
		mov ax, word ptr table5[bx+si]
		or ax, cx
		mov rez, ax
		;endRez
		
		;rez1
		CLD
        lds di, adresa
		add di, 4
		lea si, text
		mov al, text[6]
		mov cx, 5
		rep stosb
		;endRez1
		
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
			or ch, 1
			mov rez2, ch
			jmp sf2
		add cl, cl
		etx2: mov rez2, cl
		sf2: nop
		;endRez2

		;Rez3
		mov ax, 0590Eh
		mov dx, 0
		mov bx, 10h
		mul bl
		mov cx, ax
		mov ax, 0590Eh
		mov dx, 0
		mov bx, 10h
		imul bl
		add ax, cx
		mov rez3, ax
		;endRez3

		;Rez4
		masca equ   01101011b 
		mov al,     10110101b
		CBW
		xor al, masca
		sub ah, -1
		and ah, al
		mov rez4, ax
		;endRez4

		;startRez5
		mov cx, 07B7Ah ;
		mov dx, 06BD3h;
		push cx
		push dx
		mov bp, sp
		push cx
		mov ax, 05FA6h
		mov byte ptr [bp-1], al
		mov byte ptr [bp+1], ah
		pop ax
		mov rez5, ax
		pop ax 
		pop ax 
		;endRez5
		
		;startRez6
		mov ax, 0305h 
		mov bx, 0308h
		add ax, bx
		aaa
		mov rez6, ax
		;endRez6
		
		;startRez7
		CLC ; clear carry
		mov cx, 4
		mov si, offset text
		add si, 3 
		print:	
				adc si, 1 
				loop print 
		mov ax, word ptr ds:[si]
		mov rez7, ax
		;endRez7
		
		;startRez8
		mov ax, 066h
		mov bx, 086h
		add ax, bx
		daa
		SBB ax, 1
		mov rez8, ax
		;endRez8
		
		;startRez9 - STC Set carry flag => CF = 1
		STC
		mov bl, 00001100b
		rcl bl, 3
		mov bh, -1
		mov rez9, bx
		;endRez9
		 
		;rez10
		mov	al, tabx[2].a2
		mov	ah, tabx[1].a1
		mov rez10, ax 
		
		;rez11
		lea di, sir
		mov cx, lengthSir
		add di, cx
		std 
		mov al,11
		repne scasb
		mov si,di
		LODSW
		mov rez11, ax
		
		;rez12
		cld
		mov cx, 6
		lea si, tabel
		lea di, tabel2
		repe CMPSB
		neg cx
		mov rez12, cx
		
		;rez13
		mov cx, 2 ;cx<-2
		mov ah, 10Q  ; ah <- 8
		mov al, 00001101b ;al <- 0dh
		rol ax, 1 ; rotate left 
		rcl ax, cl ;<-rotate with carry left 
		mov rez13, ax ;rez13<-4068h
		
		;rez14
        ;tabel db 033h, 09Eh, 0F3h,0, 0D3h
		CLD ; df=0
        LEA SI, tabel ; mutam in si adresa de inceput a tabelului
		LEA DI, dest ; pregatim destinatia de scriere
		MOV cx, 6
		BUCLA: 
			LODSB ; incarcam urmatorul caracter din sir in AL
			STOSB ; stocam caracterul in destinatie
			DEC CX 
			JZ GATA
			TEST AL, AL 
			JNZ BUCLA
		GATA: 
		mov ax, word ptr dest[1]
		XCHG AX, rez14 ;rez14<-F39Eh
        ;endRez14
				
		;ignore the rest
		call salvareInFisier
		mov ah, 4ch
		int 21h
end start


