.Model small
.stack 100
.data 
a DD 11331133h 
b DD 0FFEEFFEEh
rez DD ?
.code 

Calcul MACRO a,b, rez

Mov ax,word ptr [a] 
ADD ax, word ptr [b]

MOV DX, word ptr [a+2]
ADC DX, word ptr [b+2] 

MOV word ptr [rez], AX
MOV word ptr [rez+2] , DX

ENDM

Start:

Mov ax, @data
Mov ds, ax

Calcul a,b,rez 

 MOV AH,4CH
INT 21H
END START