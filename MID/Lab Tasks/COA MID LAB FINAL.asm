ORG 100H

.MODEL SMALL
.STACK 100H
.DATA

MSG DB 0AH,0DH,"ENTER THREE INITIALS: $"

.CODE
MAIN PROC

    MOV AX,@DATA
    MOV DS,AX

    ; Display message
    MOV AH,9
    LEA DX,MSG
    INT 21H

    ; Input first letter
    MOV AH,1
    INT 21H
    MOV BH,AL
    ADD BH,20H

    ; Input second letter
    MOV AH,1
    INT 21H
    MOV BL,AL
    ADD BL,20H

    ; Input third letter
    MOV AH,1
    INT 21H
    MOV CH,AL
    ADD CH,20H

    ; Print third letter
    MOV AH,2
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H
    MOV DL,CH
    INT 21H

    ; Print second letter
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H
    MOV DL,BL
    INT 21H

    ; Print first letter
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H
    MOV DL,BH
    INT 21H

    MOV AH,4CH
    INT 21H

MAIN ENDP
END MAIN