.model small
.stack  

sablon struc
     _bp dw ?
     _cs_ip dw ?
    _n dw ?
sablon ends 
.data
     n dw 10
     rez dd ?
.code
 fact proc near
     push bp                     ;salvare bp
     mov bp, sp                  ;initializare cu varful stivei
     pushf                           ;salvare indicatori
     push bx
     mov bx, word ptr [bp]._n               ;preluarea param.
     cmp bx, 0                      ;conditia de oprire
jne rec
     mov ax, 1                       ;0!=1
     mov dx, 0
     jmp stop
rec: dec bx                    ;termenul urmator
     push bx                    ;transferul param.
     call near ptr fact             ;apel recursiv, cu
                                ;rezultat in DX:AX
     add sp, 2
     mov bx,2
     mul  bx
 stop: pop bx              ;refacerea reg. bx
     popf                      ;refacere indicatori
     pop bp
     retn
 fact endp
 afis proc near
    push ax                    ;salvarea registrelor
    push bx
    push cx
     push dx
    mov dx, word ptr rez+2               ;preluare din rez
    mov ax, word ptr rez
    mov cx, 0                           ;initializarea contorului
    mov bx, 10
 next: div bx                        ;se obtine pe rand in dx fiecare
                                     ;cifra zecimala
     push dx
                                    ;salvarea in stiva e necesara pt.
                                    ;afisarea in ordinea corecta
     mov dx, 0
     inc cx
     cmp ax, 0
     jne next
print: pop dx                      ;preluare din stiva
     add dl, 30h                        ;conversie la codul ASCII
     mov ah, 02h
     int 21h                            ;afisare
     loop print
     pop dx                             ;refacerea registrelor
     pop cx
     pop bx 
     pop ax
     retn
 afis endp

;fisrec endp

afisrec proc near
 
    ;mov ax, word ptr rez
    ;xor dx, dx
    mov bx, 10
    mov cx, 0
    mov dx, 0 
recaf:
    div bx
    cmp ax,0
    inc cx
    je afis_digit
    push dx
    call recaf
       pop dx


afis_digit:
    add dl, 30h
    mov ah, 02h
    int 21h
     dec cx
     cmp cx , 0 
     je et1 
    ret  

; final afisrec
    et1 :
    pop dx
    pop bx
    pop ax
    ret
afisrec endp


 start:
     mov ax, @data                      ;initializare reg. segment
     mov ds, ax
     mov ax, n
     push ax                            ;transferul param. prin stiva
     call near ptr fact                 ;DX:AX<--rezultatul
     add sp, 2
     mov word ptr rez+2, dx             ;rezultatul se depune
     mov word ptr rez, ax               ;in rez
     call near ptr afis               ;afisarea rezultatului
     mov ah, 4ch                        ;revenire DOS
     int 21h
 end start 
