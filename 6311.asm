.model small
.stack 100
.data 
	Buffer db 12
	nr dd 0FFFFFFFFh
	
.code
Count proc near
Mov ax, word ptr nr
CHECK:
Cmp ax, 0
Je DONE
SHL AX, 1
ADC CX , 0
Jmp CHECK
DONE:
Call UPPER 
Ret
Count Endp

UPPER proc near 
Mov DX , word ptr [nr+2]
CHECK_1:
Cmp DX, 0

Je DONE_1

SHL DX, 1
ADC CX , 0
Jmp CHECK_1
DONE_1:
RET
UPPER Endp
 WRITENR proc near 

MOV AX, CX
MOV BX, 10
MOV SI, 0
CONV_LOOP:
XOR DX, DX
DIV BX 
ADD DL,'0'
PUSH DX
INC SI
CMP AX, 0
JNE CONV_LOOP

PRINT_LOOP:

POP DX 
MOV AH,02H
INT 21H
DEC SI

JNZ PRINT_LOOP
RET
 WRITENR  endp
start :


	Mov ax,@data
	Mov ds, ax
	
	Mov cx , 0 
	Call Count 
	Call WRITENR
end start 
