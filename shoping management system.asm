.MODEL SMALL
.STACK 100H
.DATA       

; Strings
INTRO       DB '*****SHOPPING MANAGEMENT SYSTEM*****',10,13,'$'
INTRO2      DB '         COA PROJECT 2.0      ',10,13,'$'

MENU        DB 10,13,'KEYS     ITEMS               PRICE(BDT)',10,13,'$'

CS_MALE     DB ' 1    CASUAL SHIRT(MALE)        700$'
FS_MALE     DB 10,13,' 2    FORMAL SHIRT(MALE)        800$'
PANT_MALE   DB 10,13,' 3    PANT (MALE)             1000$'
M_SHOES     DB 10,13,' 4    MALE SHOES              1500$'
CS_FEMALE   DB 10,13,' 5    CASUAL SHIRT(FEMALE)     700$'
PANT_FEMALE DB 10,13,' 6    PANT (FEMALE)           1000$'
F_SHOES     DB 10,13,' 7    FEMALE SHOES            1500$'
PANJABI     DB 10,13,' 8    PANJABI                 900$'
KURTI       DB 10,13,' 9    KURTI                   800$'

E_CHOICE    DB 10,13,'ENTER YOUR CHOICE (1-9): $'
E_QUANTITY  DB 10,13,'ENTER QUANTITY: $'
AGAIN       DB 10,13,'BUY MORE? (1=YES, 2=NO): $'
ER_MSG      DB 10,13,'ERROR: INVALID INPUT! TRY AGAIN$'
FT          DB 10,13,'TOTAL AMOUNT: $' 
NL          DB 10,13,'$'

; Variables
PRICE       DW ?
QUANTITY    DW ?
SUBTOTAL    DW ?
TOTAL       DW 0

.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    ; Print introduction
    LEA DX, INTRO
    MOV AH, 9
    INT 21H
    LEA DX, INTRO2
    MOV AH, 9
    INT 21H
    LEA DX, NL
    MOV AH, 9
    INT 21H

;======== MAIN MENU LOOP ========
MENU_LOOP:
    ; Print menu
    LEA DX, MENU
    MOV AH, 9
    INT 21H
    
    ; Print items
    LEA DX, CS_MALE
    MOV AH, 9
    INT 21H
    LEA DX, FS_MALE
    MOV AH, 9
    INT 21H
    LEA DX, PANT_MALE
    MOV AH, 9
    INT 21H
    LEA DX, M_SHOES
    MOV AH, 9
    INT 21H
    LEA DX, CS_FEMALE
    MOV AH, 9
    INT 21H
    LEA DX, PANT_FEMALE
    MOV AH, 9
    INT 21H
    LEA DX, F_SHOES
    MOV AH, 9
    INT 21H
    LEA DX, PANJABI
    MOV AH, 9
    INT 21H
    LEA DX, KURTI
    MOV AH, 9
    INT 21H
    
    ; Get user choice
    LEA DX, E_CHOICE
    MOV AH, 9
    INT 21H
    MOV AH, 1
    INT 21H

    CMP AL, '1'
    JE ITEM1
    CMP AL, '2'
    JE ITEM2
    CMP AL, '3'
    JE ITEM3
    CMP AL, '4'
    JE ITEM4
    CMP AL, '5'
    JE ITEM5
    CMP AL, '6'
    JE ITEM6
    CMP AL, '7'
    JE ITEM7
    CMP AL, '8'
    JE ITEM8
    CMP AL, '9'
    JE ITEM9

    ; Invalid input
    LEA DX, ER_MSG
    MOV AH, 9
    INT 21H
    JMP MENU_LOOP

;========= ITEM SELECTION ========
ITEM1: MOV PRICE, 700
       JMP GET_QUANTITY
ITEM2: MOV PRICE, 800
       JMP GET_QUANTITY
ITEM3: MOV PRICE, 1000
       JMP GET_QUANTITY
ITEM4: MOV PRICE, 1500
       JMP GET_QUANTITY
ITEM5: MOV PRICE, 700
       JMP GET_QUANTITY
ITEM6: MOV PRICE, 1000
       JMP GET_QUANTITY
ITEM7: MOV PRICE, 1500
       JMP GET_QUANTITY
ITEM8: MOV PRICE, 900
       JMP GET_QUANTITY
ITEM9: MOV PRICE, 800
       JMP GET_QUANTITY

;========= GET QUANTITY ========
GET_QUANTITY:
    LEA DX, E_QUANTITY
    MOV AH, 9
    INT 21H
    
    CALL READ_NUMBER
    MOV QUANTITY, AX
    
    ; Calculate subtotal = PRICE * QUANTITY
    MOV AX, PRICE
    MUL QUANTITY
    MOV SUBTOTAL, AX
    
    ; Add to TOTAL
    ADD TOTAL, AX

    ; Ask if want to buy more
AGAIN_ASK:
    LEA DX, AGAIN
    MOV AH, 9
    INT 21H
    MOV AH, 1
    INT 21H
    CMP AL, '1'
    JE MENU_LOOP
    CMP AL, '2'
    JE SHOW_TOTAL
    LEA DX, ER_MSG
    MOV AH, 9
    INT 21H
    JMP AGAIN_ASK

;========= SHOW TOTAL ==========
SHOW_TOTAL:
    LEA DX, FT
    MOV AH, 9
    INT 21H
    
    MOV AX, TOTAL
    CALL PRINT_NUMBER

    LEA DX, NL
    MOV AH, 9
    INT 21H

    ; Exit
    MOV AH, 4CH
    INT 21H

;========= READ NUMBER - FIXED VERSION ==========
READ_NUMBER PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
    XOR BX, BX          ; BX will accumulate the number
    
READ_LOOP:
    MOV AH, 1           ; Read character
    INT 21H
    
    CMP AL, 0DH         ; Enter key?
    JE READ_DONE
    
    CMP AL, '0'         ; Less than '0'?
    JB READ_ERROR
    
    CMP AL, '9'         ; Greater than '9'?
    JA READ_ERROR
    
    ; Convert ASCII to digit
    SUB AL, '0'         ; AL now has digit value (0-9)
    MOV CL, AL          ; Save digit in CL
    XOR CH, CH          ; Clear CH to make CX = digit
    
    ; Multiply current total by 10
    MOV AX, BX          ; Move current total to AX
    MOV DX, 10          
    MUL DX              ; AX = BX * 10
    
    ; Add new digit
    ADD AX, CX          ; Add the digit
    MOV BX, AX          ; Store back in BX
    
    JMP READ_LOOP
    
READ_DONE:
    MOV AX, BX          ; Return result in AX
    POP DX
    POP CX
    POP BX
    RET
    
READ_ERROR:
    LEA DX, ER_MSG
    MOV AH, 9
    INT 21H
    XOR BX, BX          ; Reset accumulator
    JMP READ_LOOP
    
READ_NUMBER ENDP

;========= PRINT NUMBER ==========
PRINT_NUMBER PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    XOR CX, CX
    MOV BX, 10
    
PRINT_DIV:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    OR AX, AX
    JNE PRINT_DIV
    
PRINT_LOOP:
    POP DX
    OR DL, '0'
    MOV AH, 2
    INT 21H
    LOOP PRINT_LOOP
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUMBER ENDP

END MAIN