.model small
.stack 100h

PUBLIC initVideo
PUBLIC setVramSeg
PUBLIC clearScreen
PUBLIC drawBoundary
PUBLIC drawBricks
PUBLIC drawPaddle
PUBLIC drawHUD
PUBLIC drawHUDSeparator
PUBLIC updateHUDScore
PUBLIC updateHUDLives
PUBLIC updateHUDLevel
PUBLIC drawBigChar
PUBLIC drawPowerUp
PUBLIC erasePowerUp
PUBLIC drawObstacles
PUBLIC brickColours

EXTRN hudScoreStr : BYTE
EXTRN hudScoreLen : ABS
EXTRN hudLivesStr : BYTE
EXTRN hudLivesLen : ABS
EXTRN hudLevelStr : BYTE
EXTRN hudLevelLen : ABS
EXTRN hudNameLbl : BYTE
EXTRN hudNameLblLen: ABS
EXTRN playerName : BYTE
EXTRN nameLen : WORD
EXTRN paddleCol : WORD
EXTRN paddleWidth : WORD
EXTRN lives : WORD
EXTRN currentScore : WORD
EXTRN scoreBuffer : BYTE
EXTRN brickState : BYTE
EXTRN currentLevel : WORD
EXTRN numToStr : NEAR
EXTRN printText : NEAR
EXTRN puActive : WORD
EXTRN puX : WORD
EXTRN puY : WORD
EXTRN puType : WORD
EXTRN puChars : BYTE
EXTRN puColors : BYTE
EXTRN activeRows : WORD

BRICK_ROWS EQU 5
BRICK_COLS EQU 10
BRICK_START_ROW EQU 3
BRICK_START_COL EQU 5

.data
brickColours db 1Ch, 1Ah, 19h, 1Eh, 1Dh, 1Bh, 1Fh, 18h

.code

;  initVideo
initVideo PROC NEAR
    MOV AX, 0003h
    INT 10h
    MOV AH, 01h
    MOV CX, 2607h
    INT 10h

    MOV AX, 1010h
    MOV BX, 0001h
    MOV CH, 00h
    MOV CL, 0Bh
    MOV DH, 00h
    INT 10h

    MOV AX, 1010h
    MOV BX, 000Eh
    MOV CH, 3Fh
    MOV CL, 15h
    MOV DH, 3Fh
    INT 10h

    MOV AX, 1001h
    MOV BH, 0Eh
    INT 10h

    MOV AX, 1003h
    MOV BL, 0
    INT 10h

    RET
initVideo ENDP

; setVramSeg 
setVramSeg PROC NEAR
    MOV AX, 0B800h
    MOV ES, AX
    RET
setVramSeg ENDP

; clearScreen
clearScreen PROC NEAR
    CALL setVramSeg
    MOV DI, 0
    MOV AL, ' '
    MOV AH, 10h
    MOV CX, 2000
    REP STOSW
    RET
clearScreen ENDP

; drawBoundary
drawBoundary PROC NEAR
    CALL setVramSeg

    MOV AH, 1Eh

    ; Top border
    MOV DI, 0
    MOV CX, 80
    MOV AL, 0DFh
    REP STOSW

    ; Bottom border
    MOV DI, 3840
    MOV CX, 80
    MOV AL, 0DCh
    REP STOSW

    ; Side borders
    MOV DI, 0
    MOV CX, 25
sideLoop:
    MOV AL, 0DBh
    MOV ES:[DI], AX
    MOV ES:[DI+158], AX
    ADD DI, 160
    LOOP sideLoop

    RET
drawBoundary ENDP

;  drawBricks - Level-aware brick drawing
drawBricks PROC NEAR
    CALL setVramSeg
    PUSH BP
    PUSH SI
    PUSH BX

    LEA SI, brickState

    MOV BP, 0
rowLoop:
    CMP BP, activeRows
    JAE dbDone

    LEA BX, brickColours
    ADD BX, BP
    MOV AH, [BX]

    MOV BX, 0
colLoop:
    CMP BX, BRICK_COLS
    JAE nextRow

    PUSH AX
    MOV AX, BP
    ADD AX, BRICK_START_ROW
    MOV CX, 80
    MUL CX
    ADD AX, BRICK_START_COL
    MOV DX, BX
    SHL DX, 1
    MOV CX, DX
    SHL DX, 1
    ADD DX, CX
    ADD DX, BX
    ADD AX, DX
    SHL AX, 1
    MOV DI, AX
    POP AX

    PUSH BX
    PUSH AX
    MOV AX, BP
    MOV CL, 10
    MUL CL
    ADD AL, BL
    XOR BX, BX
    MOV BL, AL
    MOV AL, [SI + BX]
    MOV BL, AL
    POP AX
    MOV AL, BL
    POP BX

    CMP AL, 0
    JE drawEmpty
    CMP AL, 2
    JE drawUnbreakable

    ; Draw normal brick
    PUSH CX
    MOV CX, 6
    MOV AL, 0DBh
    REP STOSW
    POP CX
    JMP nextCol

drawUnbreakable:
    PUSH CX
    MOV CX, 6
    MOV AL, 0DBh
    PUSH AX
    MOV AH, 18h ; Silver/Grey
    REP STOSW
    POP AX
    POP CX
    JMP nextCol

drawEmpty:
    PUSH CX
    PUSH AX
    MOV CX, 7
    MOV AX, 1020h
    REP STOSW
    POP AX
    POP CX

nextCol:
    INC BX
    JMP colLoop

nextRow:
    INC BP
    JMP rowLoop

dbDone:
    POP BX
    POP SI
    POP BP
    RET
drawBricks ENDP

;  drawObstacles - Draws obstacle blocks for Level 3
; Obstacles are indestructible blocks at specific positions
drawObstacles PROC NEAR
    CMP WORD PTR currentLevel, 3
    JNE doObsDone

    CALL setVramSeg
    ; Draw 2 obstacle blocks in the play area (row 11 and row 14)
    ; Obstacle 1: row 11, cols 20-24
    MOV AX, 11
    MOV BX, 80
    MUL BX
    ADD AX, 20
    SHL AX, 1
    MOV DI, AX
    MOV AH, 18h    ; dark gray on blue
    MOV AL, 0B2h   ; a shaded block
    MOV CX, 5
    REP STOSW

    ; Obstacle 2: row 11, cols 55-59
    MOV AX, 11
    MOV BX, 80
    MUL BX
    ADD AX, 55
    SHL AX, 1
    MOV DI, AX
    MOV AH, 18h
    MOV AL, 0B2h
    MOV CX, 5
    REP STOSW

    ; Obstacle 3: row 14, cols 35-44
    MOV AX, 14
    MOV BX, 80
    MUL BX
    ADD AX, 35
    SHL AX, 1
    MOV DI, AX
    MOV AH, 18h
    MOV AL, 0B2h
    MOV CX, 10
    REP STOSW

doObsDone:
    RET
drawObstacles ENDP

;  drawPaddle - Uses paddleWidth
drawPaddle PROC NEAR
    CALL setVramSeg
    MOV AX, 23
    MOV BX, 80
    MUL BX
    ADD AX, paddleCol
    SHL AX, 1
    MOV DI, AX
    MOV CX, paddleWidth
    MOV AL, 0DFh
    MOV AH, 1Bh
    REP STOSW
    RET
drawPaddle ENDP

;  drawHUD
drawHUD PROC NEAR
    CALL setVramSeg

    MOV DI, 164
    MOV CX, hudScoreLen
    LEA SI, hudScoreStr
    MOV BL, 1Eh
    CALL printText
    CALL updateHUDScore

    MOV DI, 210
    MOV CX, hudLivesLen
    LEA SI, hudLivesStr
    MOV BL, 1Ch
    CALL printText
    CALL updateHUDLives

    MOV DI, 250
    MOV CX, hudLevelLen
    LEA SI, hudLevelStr
    MOV BL, 1Ah
    CALL printText
    CALL updateHUDLevel

    MOV DI, 280
    MOV CX, hudNameLblLen
    LEA SI, hudNameLbl
    MOV BL, 1Bh
    CALL printText

    MOV CX, nameLen
    LEA SI, playerName
    MOV BL, 1Fh
    CALL printText

    RET
drawHUD ENDP

;  drawHUDSeparator 
drawHUDSeparator PROC NEAR
    CALL setVramSeg
    MOV AH, 1Eh
    MOV AL, 0CDh
    MOV DI, 322
    MOV CX, 78
    REP STOSW
    RET
drawHUDSeparator ENDP

;  updateHUDScore 
updateHUDScore PROC NEAR
    CALL setVramSeg
    MOV AX, currentScore
    LEA SI, scoreBuffer
    CALL numToStr
    
    MOV DI, 178
    LEA SI, scoreBuffer
    MOV CX, 5
    MOV AH, 1Fh
uhsLoop:
    LODSB
    STOSW
    LOOP uhsLoop
    RET
updateHUDScore ENDP

;  updateHUDLives 
updateHUDLives PROC NEAR
    CALL setVramSeg
    MOV AX, lives
    ADD AL, '0'
    MOV AH, 1Fh
    MOV ES:[224], AX
    RET
updateHUDLives ENDP

;  updateHUDLevel - Shows current level number
updateHUDLevel PROC NEAR
    CALL setVramSeg
    MOV AX, currentLevel
    ADD AL, '0'
    MOV AH, 1Fh
    MOV ES:[264], AX
    RET
updateHUDLevel ENDP

;  drawPowerUp - Draws falling power-up character
drawPowerUp PROC NEAR
    CMP WORD PTR puActive, 0
    JE dpuDone
    CALL setVramSeg
    MOV AX, puY
    MOV BX, 80
    MUL BX
    ADD AX, puX
    SHL AX, 1
    MOV DI, AX

    ; Check if over brick
    MOV CX, ES:[DI]
    CMP CL, 0DBh
    JE dpuDone
    
    ; Get character and color based on puType
    MOV BX, puType
    LEA SI, puChars
    MOV AL, [SI + BX]
    LEA SI, puColors
    MOV AH, [SI + BX]
    ; Make it blink attribute (high bit of color)
    OR AH, 80h
    MOV ES:[DI], AX
dpuDone:
    RET
drawPowerUp ENDP

erasePowerUp PROC NEAR
    CALL setVramSeg
    MOV AX, puY
    MOV BX, 80
    MUL BX
    ADD AX, puX
    SHL AX, 1
    MOV DI, AX
    ; Check if over brick
    MOV AX, ES:[DI]
    CMP AL, 0DBh
    JE epuDone
    
    CMP WORD PTR currentLevel, 3
    JNE nrmlEpu
    CMP WORD PTR puY, 11
    JNE chkObs14Epu
    MOV AX, puX
    CMP AX, 20
    JL chkObs11bEpu
    CMP AX, 25
    JL restoreObsEpu
chkObs11bEpu:
    CMP AX, 55
    JL nrmlEpu
    CMP AX, 60
    JL restoreObsEpu
    JMP nrmlEpu
chkObs14Epu:
    CMP WORD PTR puY, 14
    JNE nrmlEpu
    MOV AX, puX
    CMP AX, 35
    JL nrmlEpu
    CMP AX, 45
    JGE nrmlEpu
restoreObsEpu:
    MOV WORD PTR ES:[DI], 18B2h
    JMP epuDone
nrmlEpu:
    MOV WORD PTR ES:[DI], 1020h
epuDone:
    RET
erasePowerUp ENDP

; Draws big 5x5 char. IN: SI=pattern, DI=VRAM offset, BL=color
drawBigChar PROC NEAR
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH DI
    PUSH SI

    MOV DL, BL
    MOV CX, 5
dbcRowLoop:
    PUSH CX
    PUSH DI
    LODSB
    MOV AH, AL
    MOV CX, 5
dbcBitLoop:
    TEST AH, 10h
    JZ dbcSkipBit
    MOV AL, 0DBh
    MOV BH, DL
    PUSH AX
    MOV AL, 0DBh
    MOV AH, DL
    MOV ES:[DI], AX
    POP AX
dbcSkipBit:
    ADD DI, 2
    SHL AH, 1
    LOOP dbcBitLoop
    
    POP DI
    ADD DI, 160
    POP CX
    LOOP dbcRowLoop
    
    POP SI
    POP DI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
drawBigChar ENDP

END