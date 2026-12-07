ORG 100H

.MODEL SMALL
.STACK 100H
.DATA

A DB 0AH,0DH,"CAPITAL LETTER: $"
B DB 0AH,0DH,"SMALL LETTER: $"

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    ;Display first message
    MOV AH, 9
    LEA DX, A
    INT 21H

    ;Input A
    MOV AH, 1
    INT 21H
    MOV BH, AL
    ADD BH, 20H

    ;Input B
    MOV AH, 1
    INT 21H
    MOV BL, AL
    ADD BL, 20H

    ;Input C
    MOV AH, 1
    INT 21H
    MOV CH, AL
    ADD CH, 20H

    ;Input D
    MOV AH, 1
    INT 21H
    MOV CL, AL
    ADD CL, 20H

    ;Display second message
    MOV AH, 9
    LEA DX, B
    INT 21H

    ;Print converted letters
    MOV AH, 2

    MOV DL, BH
    INT 21H

    MOV DL, BL
    INT 21H

    MOV DL, CH
    INT 21H

    MOV DL, CL
    INT 21H 
    
    ;Program Exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN



