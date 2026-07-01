.model small
.stack 100h
PUBLIC HomeScreen, NameScreen, MainMenuScreen
PUBLIC InstructionsScreen, HighScoresScreen, GameScreen
PUBLIC LevelSelectScreen
EXTRN initVideo: NEAR, setVramSeg: NEAR, clearScreen: NEAR
EXTRN drawBoundary: NEAR, drawBricks: NEAR, drawPaddle: NEAR
EXTRN drawHUD: NEAR, drawHUDSeparator: NEAR
EXTRN updateHUDScore: NEAR, updateHUDLives: NEAR, updateHUDLevel: NEAR
EXTRN printText: NEAR, numToStr: NEAR, clearVramRow: NEAR
EXTRN drawBigChar: NEAR, drawPowerUp: NEAR, erasePowerUp: NEAR
EXTRN drawObstacles: NEAR, randNum: NEAR, playBeep: NEAR
EXTRN gameTitle: BYTE, titleLen: ABS, titleCol: BYTE
EXTRN continueMsg: BYTE, continueMsgLen: ABS
EXTRN enterNameMsg: BYTE, enterNameMsgLen: ABS
EXTRN emptyNameMsg: BYTE, emptyNameMsgLen: ABS
EXTRN playerName: BYTE, nameLen: WORD
EXTRN welcomeStr: BYTE, welcomeLen: ABS
EXTRN charB: BYTE, charR: BYTE, charI: BYTE, charC: BYTE
EXTRN charK: BYTE, charE: BYTE, charA: BYTE
EXTRN opt1: BYTE, opt1Len: ABS, opt2: BYTE, opt2Len: ABS
EXTRN opt3: BYTE, opt3Len: ABS, opt4: BYTE, opt4Len: ABS
EXTRN selectedOpt: BYTE
EXTRN selectedLevel: BYTE
EXTRN lvlTitle: BYTE, lvlTitleLen: ABS
EXTRN lvlPrompt: BYTE, lvlPromptLen: ABS
EXTRN lvlOpt1: BYTE, lvlOpt1Len: ABS
EXTRN lvlOpt2: BYTE, lvlOpt2Len: ABS
EXTRN lvlOpt3: BYTE, lvlOpt3Len: ABS
EXTRN lvlBackMsg: BYTE, lvlBackMsgLen: ABS
EXTRN mainMenuTitle: BYTE, mainMenuTitleLen: ABS, mainMenuTitleCol: BYTE
EXTRN scoreMsg: BYTE, scoreMsgLen: ABS
EXTRN instrTitle: BYTE, instrTitleLen: ABS
EXTRN instrLine1: BYTE, instrLine1Len: ABS
EXTRN instrLine2: BYTE, instrLine2Len: ABS
EXTRN instrLine3: BYTE, instrLine3Len: ABS
EXTRN instrLine4: BYTE, instrLine4Len: ABS
EXTRN instrLine5: BYTE, instrLine5Len: ABS
EXTRN instrReturnMsg: BYTE, instrReturnMsgLen: ABS
EXTRN hsTitle: BYTE, hsTitleLen: ABS
EXTRN hsHeader: BYTE, hsHeaderLen: ABS
EXTRN playerNamesArr: BYTE, playerScoresArr: WORD, playerCount: WORD
EXTRN filename: BYTE
EXTRN hudScoreStr: BYTE, hudLivesStr: BYTE, hudLevelStr: BYTE
EXTRN hudNameLbl: BYTE, hudNameLblLen: ABS
EXTRN paddleCol: WORD, paddleWidth: WORD
EXTRN ballX: WORD, ballY: WORD, ballDX: WORD, ballDY: WORD, ballTimer: WORD
EXTRN lives: WORD, currentScore: WORD, scoreBuffer: BYTE
EXTRN brickState: BYTE, currentLevel: WORD, ballSpeedBase: WORD, activeRows: WORD
EXTRN brickColours: BYTE
EXTRN gameOverMsg: BYTE, gameOverMsgLen: ABS
EXTRN goQuitMsg: BYTE, goQuitMsgLen: ABS
EXTRN goReplayMsg: BYTE, goReplayMsgLen: ABS
EXTRN pauseMsg: BYTE, pauseMsgLen: ABS
EXTRN resumeMsg: BYTE, resumeMsgLen: ABS
EXTRN quitMsg: BYTE, quitMsgLen: ABS
EXTRN lifeLostMsg: BYTE, lifeLostMsgLen: ABS
EXTRN livesRemLbl: BYTE, livesRemLblLen: ABS
EXTRN livesLostMsg: BYTE, livesLostMsgLen: ABS
EXTRN totalLivesLost: WORD
EXTRN congratsMsg: BYTE, congratsMsgLen: ABS
EXTRN lvlClearMsg: BYTE, lvlClearMsgLen: ABS, lvlClearNum: ABS
EXTRN nextLvlMsg: BYTE, nextLvlMsgLen: ABS
EXTRN backMenuMsg: BYTE, backMenuMsgLen: ABS
EXTRN winMsg: BYTE, winMsgLen: ABS
EXTRN winSubMsg: BYTE, winSubMsgLen: ABS
EXTRN winReplayMsg: BYTE, winReplayMsgLen: ABS
EXTRN soundFileName: BYTE
EXTRN puActive: WORD, puX: WORD, puY: WORD, puType: WORD, puTimer: WORD
EXTRN puFastMsg: BYTE, puFastMsgLen: ABS
EXTRN puSlowMsg: BYTE, puSlowMsgLen: ABS
EXTRN puLifeMsg: BYTE, puLifeMsgLen: ABS
EXTRN puWideMsg: BYTE, puWideMsgLen: ABS
EXTRN puShrinkMsg: BYTE, puShrinkMsgLen: ABS
EXTRN puActiveEffect: WORD, puEffectTimer: WORD, puMsgTimer: WORD
EXTRN puChars: BYTE, puColors: BYTE
EXTRN randSeed: WORD
EXTRN prevBallX: WORD, prevBallY: WORD, prevBallX2: WORD, prevBallY2: WORD
BRICK_ROWS EQU 5
BRICK_COLS EQU 10
.code
; HomeScreen
HomeScreen PROC NEAR
    CALL initVideo
    MOV AX, 1003h
    MOV BL, 1
    INT 10h
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    MOV DI, 690
    LEA SI, charB
    MOV BL, 1Ch
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charR
    MOV BL, 1Eh
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charI
    MOV BL, 1Ah
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charC
    MOV BL, 1Bh
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charK
    MOV BL, 19h
    CALL drawBigChar
    MOV DI, 1638
    LEA SI, charB
    MOV BL, 1Dh
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charR
    MOV BL, 1Ch
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charE
    MOV BL, 1Eh
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charA
    MOV BL, 1Ah
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charK
    MOV BL, 1Bh
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charE
    MOV BL, 19h
    CALL drawBigChar
    ADD DI, 12
    LEA SI, charR
    MOV BL, 1Dh
    CALL drawBigChar
    MOV DI, 2936
    MOV CX, continueMsgLen
    LEA SI, continueMsg
    MOV BL, 9Eh
    CALL printText
hsWaitKey:
    MOV AX, 3
    INT 33h
    TEST BX, 2 ; Right Click
    JNZ hsDone
    
    MOV AH, 01h
    INT 16h
    JZ hsWaitKey
    MOV AH, 00h
    INT 16h
hsDone:
    RET
HomeScreen ENDP
; NameScreen
NameScreen PROC NEAR
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    MOV AH, 01h
    MOV CX, 0607h
    INT 10h
    MOV DI, 1664
    MOV CX, enterNameMsgLen
    LEA SI, enterNameMsg
    MOV BL, 1Bh
    CALL printText
    MOV DI, 1982
    MOV AL, ' '
    MOV AH, 70h
    MOV CX, 17
    REP STOSW
    MOV WORD PTR nameLen, 0
nsInputLoop:
    MOV AH, 02h
    MOV BH, 00h
    MOV DH, 12
    MOV DL, 32
    ADD DL, BYTE PTR nameLen
    INT 10h
    MOV AH, 00h
    INT 16h
    CMP AL, 0Dh
    JE nsEnterPressed
    CMP AL, 08h
    JE nsBackspace
    CMP AL, 'A'
    JB nsCheckLower
    CMP AL, 'Z'
    JBE nsValidChar
nsCheckLower:
    CMP AL, 'a'
    JB nsInputLoop
    CMP AL, 'z'
    JA nsInputLoop
nsValidChar:
    CMP WORD PTR nameLen, 15
    JAE nsInputLoop
    MOV BX, nameLen
    MOV [playerName + BX], AL
    INC WORD PTR nameLen
    MOV DI, 1984
    ADD DI, BX
    ADD DI, BX
    MOV AH, 70h
    MOV ES:[DI], AX
    JMP nsInputLoop
nsBackspace:
    CMP WORD PTR nameLen, 0
    JE nsInputLoop
    DEC WORD PTR nameLen
    MOV BX, nameLen
    MOV BYTE PTR [playerName + BX], ' '
    MOV DI, 1984
    ADD DI, BX
    ADD DI, BX
    MOV AL, ' '
    MOV AH, 70h
    MOV ES:[DI], AX
    JMP nsInputLoop
nsEnterPressed:
    CMP WORD PTR nameLen, 0
    JNE nsValid
    MOV DI, 2300
    MOV CX, emptyNameMsgLen
    LEA SI, emptyNameMsg
    MOV BL, 1Ch
    CALL printText
    JMP nsInputLoop
nsValid:
    MOV BX, nameLen
    MOV BYTE PTR [playerName + BX], 0
    MOV AH, 01h
    MOV CX, 2607h
    INT 10h
    ; Seed the random number generator with timer
    XOR AX, AX
    INT 1Ah
    MOV randSeed, DX
    RET
NameScreen ENDP
; MainMenuScreen
MainMenuScreen PROC NEAR
    MOV BYTE PTR selectedOpt, 0
mmRedraw:
    CALL initVideo
    MOV AX, 1003h
    MOV BL, 1
    INT 10h
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    MOV DI, 872
    MOV CX, mainMenuTitleLen
    LEA SI, mainMenuTitle
    LEA BX, mainMenuTitleCol
mmTitleLoop:
    LODSB
    MOV AH, [BX]
    STOSW
    INC BX
    LOOP mmTitleLoop
    MOV AX, 9
    ADD AX, nameLen
    MOV BX, AX
    SHR BX, 1
    MOV AX, 40
    SUB AX, BX
    SHL AX, 1
    MOV BX, AX
    MOV AX, 1120
    ADD AX, BX
    MOV DI, AX
    MOV CX, welcomeLen
    LEA SI, welcomeStr
    MOV BL, 1Fh
    CALL printText
    MOV CX, nameLen
    CMP CX, 0
    JE mmSkipName
    LEA SI, playerName
    MOV BL, 1Eh
    CALL printText
mmSkipName:
    MOV DI, 1508
    MOV CX, scoreMsgLen
    LEA SI, scoreMsg
    MOV BL, 1Fh
    CALL printText
    MOV AX, currentScore
    LEA SI, scoreBuffer
    CALL numToStr
    MOV CX, 5
    LEA SI, scoreBuffer
    MOV BL, 1Ah
    CALL printText
    CALL mmDrawOptions
mmInputLoop:
    ; 1. Check Mouse Position for Hover
    MOV AX, 3
    INT 33h
    PUSH BX ; Save button status
    
    MOV AX, DX
    MOV CL, 3
    SHR AX, CL ; Row (0-24)
    
    ; Determine if we are hovering over an option
    MOV DL, 0FFh
    CMP AX, 11
    JE mmH0
    CMP AX, 13
    JE mmH1
    CMP AX, 15
    JE mmH2
    CMP AX, 17
    JE mmH3
    JMP mmProcHover
mmH0: MOV DL, 0
    JMP mmProcHover
mmH1: MOV DL, 1
    JMP mmProcHover
mmH2: MOV DL, 2
    JMP mmProcHover
mmH3: MOV DL, 3
    
mmProcHover:
    CMP DL, 0FFh
    JE mmCheckClick
    CMP DL, selectedOpt
    JE mmCheckClick
    ; Highlight changed! Redraw.
    MOV selectedOpt, DL
    CALL mmDrawOptions

mmCheckClick:
    POP BX ; Restore button status
    TEST BX, 1 ; Left Click
    JNZ mmDone

mmCheckRight:
    TEST BX, 2 ; Right Click
    JZ mmCheckKbd
    ; Right click in main menu? Currently no action needed
    
mmCheckKbd:
    MOV AH, 01h
    INT 16h
    JZ mmInputLoop
    MOV AH, 00h
    INT 16h
    CMP AH, 48h
    JE mmUp
    CMP AH, 50h
    JE mmDown
    CMP AL, 0Dh
    JE mmDone
    JMP mmInputLoop
mmUp:
    CMP BYTE PTR selectedOpt, 0
    JE mmWrapUp
    DEC selectedOpt
    CALL mmDrawOptions
    JMP mmInputLoop
mmWrapUp:
    MOV BYTE PTR selectedOpt, 3
    CALL mmDrawOptions
    JMP mmInputLoop
mmDown:
    CMP BYTE PTR selectedOpt, 3
    JE mmWrapDown
    INC selectedOpt
    CALL mmDrawOptions
    JMP mmInputLoop
mmWrapDown:
    MOV BYTE PTR selectedOpt, 0
    CALL mmDrawOptions
    JMP mmInputLoop
mmDone:
    RET
MainMenuScreen ENDP
mmDrawOptions PROC NEAR
    CALL setVramSeg
    MOV DI, 1824
    MOV CX, opt1Len
    LEA SI, opt1
    MOV BL, 1Dh
    CMP BYTE PTR selectedOpt, 0
    JNE mmO1
    MOV BL, 0D0h
mmO1: CALL printText
    MOV DI, 2144
    MOV CX, opt2Len
    LEA SI, opt2
    MOV BL, 1Bh
    CMP BYTE PTR selectedOpt, 1
    JNE mmO2
    MOV BL, 0B0h
mmO2: CALL printText
    MOV DI, 2464
    MOV CX, opt3Len
    LEA SI, opt3
    MOV BL, 1Eh
    CMP BYTE PTR selectedOpt, 2
    JNE mmO3
    MOV BL, 0E0h
mmO3: CALL printText
    MOV DI, 2784
    MOV CX, opt4Len
    LEA SI, opt4
    MOV BL, 1Ch
    CMP BYTE PTR selectedOpt, 3
    JNE mmO4
    MOV BL, 0C0h
mmO4: CALL printText
    RET
mmDrawOptions ENDP

; LevelSelectScreen - returns selectedLevel = 0,1,2 (level-1) or 0FFh if back
LevelSelectScreen PROC NEAR
    MOV BYTE PTR selectedLevel, 0
lsRedraw:
    CALL initVideo
    MOV AX, 1003h
    MOV BL, 1
    INT 10h
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    ; Title (row 5, centered ~col 34)
    MOV DI, 868
    MOV CX, lvlTitleLen
    LEA SI, lvlTitle
    MOV BL, 1Eh
    CALL printText
    ; Prompt (row 8, centered ~col 28)
    MOV DI, 1336
    MOV CX, lvlPromptLen
    LEA SI, lvlPrompt
    MOV BL, 1Fh
    CALL printText
    ; Back message (row 22)
    MOV DI, 3568
    MOV CX, lvlBackMsgLen
    LEA SI, lvlBackMsg
    MOV BL, 17h
    CALL printText
    CALL lsDrawOptions
lsInputLoop:
    MOV AX, 3
    INT 33h
    PUSH BX
    MOV AX, DX
    MOV CL, 3
    SHR AX, CL ; Row (0-24)
    MOV DL, 0FFh
    CMP AX, 11
    JE lsH0
    CMP AX, 13
    JE lsH1
    CMP AX, 15
    JE lsH2
    JMP lsProcHover
lsH0: MOV DL, 0
    JMP lsProcHover
lsH1: MOV DL, 1
    JMP lsProcHover
lsH2: MOV DL, 2
lsProcHover:
    CMP DL, 0FFh
    JE lsCheckClick
    CMP DL, selectedLevel
    JE lsCheckClick
    MOV selectedLevel, DL
    CALL lsDrawOptions
lsCheckClick:
    POP BX
    TEST BX, 1 ; Left click
    JNZ lsDone
    TEST BX, 2 ; Right click = back
    JNZ lsBack
lsCheckKbd:
    MOV AH, 01h
    INT 16h
    JZ lsInputLoop
    MOV AH, 00h
    INT 16h
    CMP AH, 48h ; Up
    JE lsUp
    CMP AH, 50h ; Down
    JE lsDown
    CMP AL, 0Dh ; Enter
    JE lsDone
    CMP AL, 1Bh ; ESC = back
    JE lsBack
    JMP lsInputLoop
lsUp:
    CMP BYTE PTR selectedLevel, 0
    JE lsWrapUp
    DEC selectedLevel
    CALL lsDrawOptions
    JMP lsInputLoop
lsWrapUp:
    MOV BYTE PTR selectedLevel, 2
    CALL lsDrawOptions
    JMP lsInputLoop
lsDown:
    CMP BYTE PTR selectedLevel, 2
    JE lsWrapDown
    INC selectedLevel
    CALL lsDrawOptions
    JMP lsInputLoop
lsWrapDown:
    MOV BYTE PTR selectedLevel, 0
    CALL lsDrawOptions
    JMP lsInputLoop
lsBack:
    MOV BYTE PTR selectedLevel, 0FFh
lsDone:
    RET
LevelSelectScreen ENDP

lsDrawOptions PROC NEAR
    CALL setVramSeg
    ; Level 1 - row 11, col 31 -> 11*160 + 62 = 1822
    MOV DI, 1822
    MOV CX, lvlOpt1Len
    LEA SI, lvlOpt1
    MOV BL, 1Dh
    CMP BYTE PTR selectedLevel, 0
    JNE lsD1
    MOV BL, 0D0h
lsD1: CALL printText
    ; Level 2 - row 13 -> 2142
    MOV DI, 2142
    MOV CX, lvlOpt2Len
    LEA SI, lvlOpt2
    MOV BL, 1Bh
    CMP BYTE PTR selectedLevel, 1
    JNE lsD2
    MOV BL, 0B0h
lsD2: CALL printText
    ; Level 3 - row 15 -> 2462
    MOV DI, 2462
    MOV CX, lvlOpt3Len
    LEA SI, lvlOpt3
    MOV BL, 1Eh
    CMP BYTE PTR selectedLevel, 2
    JNE lsD3
    MOV BL, 0E0h
lsD3: CALL printText
    RET
lsDrawOptions ENDP
; InstructionsScreen 
InstructionsScreen PROC NEAR
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    MOV DI, 386
    MOV CX, titleLen
    LEA SI, gameTitle
    LEA BX, titleCol
instrTitleLoop:
    LODSB
    MOV AH, [BX]
    STOSW
    INC BX
    LOOP instrTitleLoop
    MOV DI, 868
    MOV CX, instrTitleLen
    LEA SI, instrTitle
    MOV BL, 1Eh
    CALL printText
    MOV DI, 1308
    MOV CX, instrLine1Len
    LEA SI, instrLine1
    MOV BL, 1Fh
    CALL printText
    MOV DI, 1632 ; Row 10, Col 16 (Center 48 chars)
    MOV CX, instrLine2Len
    LEA SI, instrLine2
    MOV BL, 1Fh
    CALL printText
    MOV DI, 1960 ; Row 12, Col 20 (Center 40 chars)
    MOV CX, instrLine3Len
    LEA SI, instrLine3
    MOV BL, 1Fh
    CALL printText
    MOV DI, 2282 ; Row 14, Col 21 (Center 38 chars)
    MOV CX, instrLine4Len
    LEA SI, instrLine4
    MOV BL, 1Ah
    CALL printText
    MOV DI, 2588
    MOV CX, instrLine5Len
    LEA SI, instrLine5
    MOV BL, 1Bh
    CALL printText
    MOV DI, 3556
    MOV CX, instrReturnMsgLen
    LEA SI, instrReturnMsg
    MOV BL, 17h
    CALL printText
instrWait:
    MOV AX, 3
    INT 33h
    TEST BX, 2 ; Right Click
    JNZ instrDone
    
    MOV AH, 01h
    INT 16h
    JZ instrWait
    MOV AH, 00h
    INT 16h
instrDone:
    RET
InstructionsScreen ENDP
; HighScoresScreen 
HighScoresScreen PROC NEAR
    PUSH DS
    POP ES
    MOV AH, 3Dh
    MOV AL, 2
    LEA DX, filename
    INT 21h
    JC hsFileNotFound
    MOV BX, AX
    MOV AH, 3Fh
    MOV CX, 2
    LEA DX, playerCount
    INT 21h
    MOV AH, 3Fh
    MOV CX, 1500
    LEA DX, playerNamesArr
    INT 21h
    MOV AH, 3Fh
    MOV CX, 200
    LEA DX, playerScoresArr
    INT 21h
    MOV AH, 3Eh
    INT 21h
    JMP hsCheckPlayer
hsFileNotFound:
    MOV WORD PTR playerCount, 0
hsCheckPlayer:
    MOV CX, playerCount
    CMP CX, 0
    JE hsAddNew
    MOV BX, 0
hsFindLoop:
    PUSH CX
    MOV AX, 15
    MUL BX
    MOV DI, AX
    LEA SI, playerName
    MOV CX, 15
hsCmpLoop:
    MOV AL, [SI]
    CMP AL, playerNamesArr[DI]
    JNE hsNotThis
    INC SI
    INC DI
    LOOP hsCmpLoop
    JMP hsFoundUpdate
hsNotThis:
    POP CX
    INC BX
    LOOP hsFindLoop
    JMP hsAddNew
hsFoundUpdate:
    POP CX
    MOV SI, BX
    SHL SI, 1
    MOV AX, currentScore
    CMP AX, playerScoresArr[SI]
    JBE hsSort
    MOV playerScoresArr[SI], AX
    JMP hsSort
hsAddNew:
    CMP WORD PTR playerCount, 100
    JAE hsSort
    MOV BX, playerCount
    MOV AX, 15
    MUL BX
    MOV DI, AX
    LEA SI, playerName
    MOV CX, 15
hsCopyName:
    MOV AL, [SI]
    MOV playerNamesArr[DI], AL
    INC SI
    INC DI
    LOOP hsCopyName
    MOV SI, BX
    SHL SI, 1
    MOV AX, currentScore
    MOV playerScoresArr[SI], AX
    INC WORD PTR playerCount
hsSort:
    MOV CX, playerCount
    DEC CX
    CMP CX, 0
    JLE hsSaveFile
hsOuterLoop:
    PUSH CX
    MOV BX, 0
hsInnerLoop:
    MOV SI, BX
    SHL SI, 1
    MOV AX, playerScoresArr[SI]
    MOV DX, playerScoresArr[SI+2]
    CMP AX, DX
    JAE hsNoSwap
    MOV playerScoresArr[SI], DX
    MOV playerScoresArr[SI+2], AX
    PUSH CX
    MOV AX, 15
    MUL BX
    MOV DI, AX
    MOV SI, DI
    ADD SI, 15
    MOV CX, 15
hsSwapNames:
    MOV AL, playerNamesArr[DI]
    MOV DL, playerNamesArr[SI]
    MOV playerNamesArr[DI], DL
    MOV playerNamesArr[SI], AL
    INC DI
    INC SI
    LOOP hsSwapNames
    POP CX
hsNoSwap:
    INC BX
    LOOP hsInnerLoop
    POP CX
    LOOP hsOuterLoop
hsSaveFile:
    MOV AH, 3Ch
    MOV CX, 0
    LEA DX, filename
    INT 21h
    JC hsDrawScreen
    MOV BX, AX
    MOV AH, 40h
    MOV CX, 2
    LEA DX, playerCount
    INT 21h
    MOV AH, 40h
    MOV CX, 1500
    LEA DX, playerNamesArr
    INT 21h
    MOV AH, 40h
    MOV CX, 200
    LEA DX, playerScoresArr
    INT 21h
    MOV AH, 3Eh
    INT 21h
hsDrawScreen:
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    MOV DI, 386
    MOV CX, titleLen
    LEA SI, gameTitle
    LEA BX, titleCol
hsTitleHSLoop:
    LODSB
    MOV AH, [BX]
    STOSW
    INC BX
    LOOP hsTitleHSLoop
    MOV DI, 868
    MOV CX, hsTitleLen
    LEA SI, hsTitle
    MOV BL, 1Eh
    CALL printText
    MOV DI, 1324
    MOV CX, hsHeaderLen
    LEA SI, hsHeader
    MOV BL, 1Bh
    CALL printText
    MOV CX, playerCount
    CMP CX, 5
    JBE hsTop5OK
    MOV CX, 5
hsTop5OK:
    MOV BX, 0
    MOV DI, 1644
hsListLoop:
    CMP CX, 0
    JE hsWaitKey
    PUSH CX
    PUSH DI
    MOV AX, BX
    INC AX
    LEA SI, scoreBuffer
    CALL numToStr
    MOV CX, 5
    LEA SI, scoreBuffer
    PUSH BX
    MOV BL, 1Fh
    CALL printText
    POP BX
    POP DI
    PUSH DI
    ADD DI, 20
    MOV CX, 15
    MOV AX, 15
    PUSH DX
    MUL BX
    POP DX
    LEA SI, playerNamesArr
    ADD SI, AX
    PUSH BX
    MOV BL, 1Fh
    CALL printText
    POP BX
    POP DI
    PUSH DI
    ADD DI, 60
    MOV SI, BX
    SHL SI, 1
    MOV AX, playerScoresArr[SI]
    LEA SI, scoreBuffer
    CALL numToStr
    MOV CX, 5
    LEA SI, scoreBuffer
    PUSH BX
    MOV BL, 1Ah
    CALL printText
    POP BX
    POP DI
    ADD DI, 320
    INC BX
    POP CX
    DEC CX
    JNZ hsListLoop
hsWaitKey:
    MOV DI, 3556
    MOV CX, instrReturnMsgLen
    LEA SI, instrReturnMsg
    MOV BL, 17h
    CALL printText
hsWaitKeyLoop:
    MOV AX, 3
    INT 33h
    TEST BX, 2 ; Right Click
    JNZ hsDone
    
    MOV AH, 01h
    INT 16h
    JZ hsWaitKeyLoop
    MOV AH, 00h
    INT 16h
hsDone:
    RET
HighScoresScreen ENDP
; initLevel - Sets bricks and speed per level
initLevel PROC NEAR
    CMP WORD PTR currentLevel, 1
    JE ilLevel1
    CMP WORD PTR currentLevel, 2
    JE ilLevel2
    JMP ilLevel3
ilLevel1:
    MOV WORD PTR activeRows, 5
    LEA DI, brickState
    MOV AL, 1
    MOV CX, 50
ilFill1:
    MOV [DI], AL
    INC DI
    LOOP ilFill1
    MOV WORD PTR ballSpeedBase, 5
    MOV WORD PTR paddleWidth, 10
    RET
ilLevel2:
    MOV WORD PTR activeRows, 8
    LEA DI, brickState
    MOV AL, 1
    MOV CX, 80
ilFill2:
    MOV [DI], AL
    INC DI
    LOOP ilFill2
    MOV WORD PTR ballSpeedBase, 4
    MOV WORD PTR paddleWidth, 10
    LEA DI, brickState
    MOV CX, 8
    MOV BX, 0
ilL2Row:
    MOV BYTE PTR [DI+BX+4], 0
    MOV BYTE PTR [DI+BX+5], 0
    ADD BX, 10
    LOOP ilL2Row
    RET
ilLevel3:
    MOV WORD PTR ballSpeedBase, 3
    MOV WORD PTR paddleWidth, 10
    MOV WORD PTR activeRows, 8
    LEA DI, brickState
    ; Fill first 8 rows (80 bricks)
    MOV CX, 80
ilL3Fill:
    MOV BYTE PTR [DI], 1
    INC DI
    LOOP ilL3Fill
    
    LEA DI, brickState
    RET
initLevel ENDP
; GameScreen
GameScreen PROC NEAR
    ; Hide Mouse during game
    MOV AX, 2
    INT 33h
    MOV WORD PTR paddleCol, 35
    MOV WORD PTR ballX, 40
    MOV WORD PTR ballY, 20
    MOV WORD PTR ballDX, 1
    MOV WORD PTR ballDY, 1
    MOV WORD PTR puActive, 0
    MOV WORD PTR puActiveEffect, 0
    MOV WORD PTR puEffectTimer, 0

    CALL initLevel
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    CALL drawBricks
    CALL drawObstacles
    CALL drawHUD
    CALL drawHUDSeparator
    CALL updateHUDScore
    CALL updateHUDLives
    CALL updateHUDLevel
    CALL drawPaddle
    CALL gsDrawBall

gameLoop:
    MOV AH, 86h
    MOV CX, 0000h
    MOV DX, 4E20h
    INT 15h
    MOV AH, 01h
    INT 16h
    JZ gsTimerStuff
    MOV AH, 00h
    INT 16h
    CMP AL, 'a'
    JE gsMoveLeft
    CMP AL, 'A'
    JE gsMoveLeft
    CMP AH, 4Bh
    JE gsMoveLeft
    CMP AL, 'd'
    JE gsMoveRight
    CMP AL, 'D'
    JE gsMoveRight
    CMP AH, 4Dh
    JE gsMoveRight
    CMP AL, 'p'
    JE gsPause
    CMP AL, 'P'
    JE gsPause
    JMP gsTimerStuff

gsMoveLeft:
    CALL gsErasePaddle
    CMP WORD PTR paddleCol, 2
    JG gsLeftSub
    MOV WORD PTR paddleCol, 1
    JMP gsLeftOK
gsLeftSub:
    SUB WORD PTR paddleCol, 2
gsLeftOK:
    CALL drawPaddle
    JMP gsTimerStuff
gsMoveRight:
    CALL gsErasePaddle
    ADD WORD PTR paddleCol, 2
    MOV AX, 79
    SUB AX, paddleWidth
    CMP paddleCol, AX
    JLE gsRightOK
    MOV paddleCol, AX
gsRightOK:
    CALL drawPaddle
gsTimerStuff:
    ; Power-up effect timer (levels 2 & 3 only)
    CMP WORD PTR puEffectTimer, 0
    JE gsNoEffectTick
    DEC WORD PTR puEffectTimer
    CMP WORD PTR puEffectTimer, 0
    JNE gsNoEffectTick
    ; Effect expired - restore defaults
    CMP WORD PTR puActiveEffect, 1
    JE gsRestoreSpeed
    CMP WORD PTR puActiveEffect, 2
    JE gsRestoreSpeed
    CMP WORD PTR puActiveEffect, 3
    JE gsRestorePaddle
    JMP gsEffectCleared
gsRestoreSpeed:
    ; Restore speed based on current level (without resetting bricks)
    CMP WORD PTR currentLevel, 1
    JE gsRS_L1
    CMP WORD PTR currentLevel, 2
    JE gsRS_L2
    MOV WORD PTR ballSpeedBase, 3
    JMP gsEffectCleared
gsRS_L1:
    MOV WORD PTR ballSpeedBase, 5
    JMP gsEffectCleared
gsRS_L2:
    MOV WORD PTR ballSpeedBase, 4
    JMP gsEffectCleared
gsRestorePaddle:
    CALL gsErasePaddle
    MOV WORD PTR paddleWidth, 10
    CALL drawPaddle
gsEffectCleared:
    MOV WORD PTR puActiveEffect, 0
gsNoEffectTick:
    ; Power-up message auto-clear timer
    CMP WORD PTR puMsgTimer, 0
    JE gsNoMsgTick
    DEC WORD PTR puMsgTimer
    CMP WORD PTR puMsgTimer, 0
    JNE gsNoMsgTick
    ; Clear the message row (row 21, cols 1-78)
    CALL setVramSeg
    MOV DI, 3362
    MOV AL, ' '
    MOV AH, 10h
    MOV CX, 20
    REP STOSW
gsNoMsgTick:
    ; Power-up falling (levels 2 & 3 only)
    CMP WORD PTR currentLevel, 1
    JE gsBallTimerCheck
    CMP WORD PTR puActive, 0
    JE gsBallTimerCheck
    INC WORD PTR puTimer
    CMP WORD PTR puTimer, 6
    JL gsBallTimerCheck
    MOV WORD PTR puTimer, 0
    CALL erasePowerUp
    INC WORD PTR puY
    ; Check if hit paddle
    MOV AX, puY
    CMP AX, 23
    JNE gsPuCheckOff
    MOV AX, puX
    CMP AX, paddleCol
    JL gsPuCheckOff
    MOV BX, paddleCol
    ADD BX, paddleWidth
    CMP AX, BX
    JGE gsPuCheckOff
    ; Collected!
    MOV WORD PTR puActive, 0
    CALL gsApplyPowerUp
    JMP gsBallTimerCheck
gsPuCheckOff:
    CMP WORD PTR puY, 24
    JL gsPuDraw
    MOV WORD PTR puActive, 0
    JMP gsBallTimerCheck
gsPuDraw:
    CALL drawPowerUp
gsBallTimerCheck:
    INC WORD PTR ballTimer
    MOV AX, ballSpeedBase
    CMP ballTimer, AX
    JL gsLoopBack
    MOV WORD PTR ballTimer, 0
    JMP gsUpdateBall
gsLoopBack:
    JMP gameLoop
gsUpdateBall:
    CALL gsEraseBall
    MOV AX, ballDX
    ADD ballX, AX
    CMP WORD PTR ballX, 1
    JG gsRightWall
    MOV WORD PTR ballX, 1
    NEG WORD PTR ballDX
    ; Wall bounce sound
    MOV BX, 2000
    MOV CX, 2
    CALL playBeep
    JMP gsMoveY
gsRightWall:
    CMP WORD PTR ballX, 77
    JL gsMoveY
    MOV WORD PTR ballX, 77
    NEG WORD PTR ballDX
    MOV BX, 2000
    MOV CX, 2
    CALL playBeep
gsMoveY:
    MOV AX, ballDY
    ADD ballY, AX
    CMP WORD PTR currentLevel, 1
    JNE gsNotL1Bounce
    CMP WORD PTR ballY, 2
    JMP gsCheckBounce
gsNotL1Bounce:
    CMP WORD PTR ballY, 3
gsCheckBounce:
    JG gsCheckPaddle
    MOV AX, ballY
    CMP AX, 2
    JL gsClamp2
    CMP WORD PTR currentLevel, 1
    JE gsDoBounce
    CMP AX, 3
    JL gsClamp3
    JMP gsDoBounce
gsClamp2:
    MOV WORD PTR ballY, 2
    JMP gsDoBounce
gsClamp3:
    MOV WORD PTR ballY, 3
gsDoBounce:
    NEG WORD PTR ballDY
    MOV BX, 2000
    MOV CX, 2
    CALL playBeep
    JMP gsCheckBricks
gsCheckPaddle:
    CMP WORD PTR ballY, 23
    JNE gsCheckObstacle
    MOV AX, ballX
    CMP AX, paddleCol
    JL gsCheckBottom
    MOV BX, paddleCol
    ADD BX, paddleWidth
    CMP AX, BX
    JGE gsCheckBottom
    NEG WORD PTR ballDY
    MOV WORD PTR ballY, 22
    ; Paddle hit sound
    MOV BX, 1500
    MOV CX, 3
    CALL playBeep
    JMP gsCheckBricks
gsCheckBottom:
    DEC WORD PTR lives
    INC WORD PTR totalLivesLost
    CALL updateHUDLives
    ; Life lost sound
    MOV BX, 500
    MOV CX, 15
    CALL playBeep
    CMP WORD PTR lives, 0
    JG gsLivesLeft
    JMP gsGameOver
gsLivesLeft:
    MOV WORD PTR paddleCol, 35
    MOV WORD PTR ballX, 40
    MOV WORD PTR ballY, 20
    MOV WORD PTR ballDX, 1
    MOV WORD PTR ballDY, 1
    MOV AX, ballX
    MOV prevBallX, AX
    MOV prevBallX2, AX
    MOV AX, ballY
    MOV prevBallY, AX
    MOV prevBallY2, AX
    ; Reset all power-up state on life loss
    MOV WORD PTR puActive, 0
    MOV WORD PTR puActiveEffect, 0
    MOV WORD PTR puEffectTimer, 0
    ; Reset speed/paddle based on level (without resetting bricks)
    MOV WORD PTR paddleWidth, 10
    CMP WORD PTR currentLevel, 1
    JE gsLL_L1
    CMP WORD PTR currentLevel, 2
    JE gsLL_L2
    MOV WORD PTR ballSpeedBase, 3
    JMP gsLL_Done
gsLL_L2:
    MOV WORD PTR ballSpeedBase, 4
    JMP gsLL_Done
gsLL_L1:
    MOV WORD PTR ballSpeedBase, 5
gsLL_Done:

    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    MOV DI, 1820
    MOV CX, lifeLostMsgLen
    LEA SI, lifeLostMsg
    MOV BL, 1Bh
    CALL printText
    MOV DI, 2142
    MOV CX, livesRemLblLen
    LEA SI, livesRemLbl
    MOV BL, 1Ah
    CALL printText
    MOV AX, lives
    ADD AL, '0'
    MOV AH, 1Ah
    STOSW
    
    MOV DI, 2466
    MOV CX, livesLostMsgLen
    LEA SI, livesLostMsg
    MOV BL, 1Ch
    CALL printText
    
    MOV AX, totalLivesLost
    LEA SI, scoreBuffer
    CALL numToStr
    LEA SI, scoreBuffer
    MOV CX, 4
gsLL_skipZero:
    CMP BYTE PTR [SI], '0'
    JNE gsLL_printNum
    INC SI
    LOOP gsLL_skipZero
gsLL_printNum:
    INC CX
    MOV BL, 1Ch
    CALL printText

gsWaitLife:
    MOV AH, 00h
    INT 16h
    CMP AL, 'p'
    JE gsResumeLife
    CMP AL, 'P'
    JE gsResumeLife
    JMP gsWaitLife
gsResumeLife:
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    CALL drawBricks
    CALL drawObstacles
    CALL drawHUD
    CALL drawHUDSeparator
    CALL updateHUDScore
    CALL updateHUDLives
    CALL updateHUDLevel
    CALL drawPaddle
    CALL gsDrawBall
    JMP gameLoop
gsCheckObstacle:
    CMP WORD PTR currentLevel, 3
    JNE gsCheckBricks
    ; Check obstacle at row 11
    CMP WORD PTR ballY, 11
    JNE gsChkObs2
    MOV AX, ballX
    CMP AX, 20
    JL gsChkObs1b
    CMP AX, 25
    JL gsObsBounce
gsChkObs1b:
    CMP AX, 55
    JL gsChkObs2
    CMP AX, 60
    JL gsObsBounce
gsChkObs2:
    CMP WORD PTR ballY, 14
    JNE gsCheckBricks
    MOV AX, ballX
    CMP AX, 35
    JL gsCheckBricks
    CMP AX, 45
    JGE gsCheckBricks
gsObsBounce:
    NEG WORD PTR ballDY
    MOV BX, 3000
    MOV CX, 2
    CALL playBeep
gsCheckBricks:
    CMP WORD PTR ballY, 3
    JL gsDrawBallAndLoop
    MOV AX, activeRows
    ADD AX, 2
    CMP ballY, AX
    JG gsDrawBallAndLoop
    CALL setVramSeg
    MOV AX, ballY
    MOV BX, 80
    MUL BX
    ADD AX, ballX
    SHL AX, 1
    MOV DI, AX
    MOV AX, ES:[DI]
    CMP AL, 0DBh
    JNE gsDrawBallAndLoop
    CALL gsPerformHit
    CMP AH, 1
    JE gsLevelComplete
    JMP gsDrawBallAndLoop
gsPerformHit PROC NEAR
    NEG WORD PTR ballDY
    ; Brick hit sound
    MOV BX, 1000
    MOV CX, 3
    CALL playBeep
    
    ; Check if unbreakable
    MOV AX, ballY
    SUB AX, 3
    MOV BL, 10
    MUL BL
    MOV BX, ballX
    SUB BX, 5
    PUSH AX
    MOV AX, BX
    XOR DX, DX
    MOV BX, 7
    DIV BX
    POP BX
    ADD BX, AX
    LEA DI, brickState
    CMP BYTE PTR [DI + BX], 2
    JE gsUnbreakDone
    
    MOV SI, ballX
gsScanLeft:
    CMP SI, 2
    JL gsScanRight
    MOV AX, ballY
    MOV BX, 80
    MUL BX
    ADD AX, SI
    SHL AX, 1
    MOV DI, AX
    MOV AX, ES:[DI]
    CMP AL, 0DBh
    JNE gsScanRight
    MOV WORD PTR ES:[DI], 1020h
    DEC SI
    JMP gsScanLeft
gsScanRight:
    MOV SI, ballX
    INC SI
gsScanRightLoop:
    CMP SI, 78
    JG gsMarkBrickDead
    MOV AX, ballY
    MOV BX, 80
    MUL BX
    ADD AX, SI
    SHL AX, 1
    MOV DI, AX
    MOV AX, ES:[DI]
    CMP AL, 0DBh
    JNE gsMarkBrickDead
    MOV WORD PTR ES:[DI], 1020h
    INC SI
    JMP gsScanRightLoop
gsMarkBrickDead:
    MOV AX, ballY
    SUB AX, 3
    MOV BX, 10
    MUL BX
    MOV BX, ballX
    SUB BX, 5
    PUSH AX
    MOV AX, BX
    XOR DX, DX
    MOV BX, 7
    DIV BX
    POP BX
    ADD BX, AX
    LEA DI, brickState
    MOV AL, [DI + BX]
    CMP AL, 2
    JE gsUnbreakableHit
    MOV BYTE PTR [DI + BX], 0
gsAddScore:
    ADD WORD PTR currentScore, 10
    CALL updateHUDScore
    JMP gsCheckRemainingStart
gsUnbreakableHit:
gsUnbreakDone:
    RET

gsCheckRemainingStart:
    ; Spawn power-up on levels 2 & 3 (1 in 3 chance)
    CMP WORD PTR currentLevel, 1
    JE gsNoSpawnPU
    CMP WORD PTR puActive, 1
    JE gsNoSpawnPU
    CALL randNum
    XOR DX, DX
    MOV BX, 3
    DIV BX
    CMP DX, 0
    JNE gsNoSpawnPU
    MOV WORD PTR puActive, 1
    MOV AX, ballX
    MOV puX, AX
    MOV AX, ballY
    INC AX
    MOV puY, AX
    MOV WORD PTR puTimer, 0
    ; Random type 0-3
    CALL randNum
    XOR DX, DX
    MOV BX, 4
    DIV BX
    MOV puType, DX
gsNoSpawnPU:

    LEA SI, brickState
    MOV AX, activeRows
    MOV BL, 10
    MUL BL
    MOV CX, AX
    MOV DX, 0
gsCheckRemaining:
    LODSB
    CMP AL, 1 ; Only count breakable bricks
    JNE gsSkipCount
    INC DX
gsSkipCount:
    LOOP gsCheckRemaining
    
    CMP DX, 0
    JE gsDoLevelComplete
    XOR AH, AH
    RET
gsDoLevelComplete:
    MOV AH, 1
    RET
gsPerformHit ENDP
    JMP gsDrawBallAndLoop
gsLevelComplete:
    ; Level complete sound
    MOV BX, 800
    MOV CX, 10
    CALL playBeep
    MOV BX, 600
    MOV CX, 10
    CALL playBeep
    MOV BX, 400
    MOV CX, 15
    CALL playBeep
    CMP WORD PTR currentLevel, 3
    JE gsWinScreen
    ; Show level clear screen
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    ; Update level clear message digit
    MOV AX, currentLevel
    ADD AL, '0'
    LEA SI, lvlClearMsg
    MOV [SI + lvlClearNum], AL
    MOV DI, 1344
    MOV CX, congratsMsgLen
    LEA SI, congratsMsg
    MOV BL, 1Ah
    CALL printText
    MOV DI, 1664
    MOV CX, lvlClearMsgLen
    LEA SI, lvlClearMsg
    MOV BL, 1Eh
    CALL printText
    MOV DI, 1986
    MOV CX, scoreMsgLen
    LEA SI, scoreMsg
    MOV BL, 1Fh
    CALL printText
    MOV AX, currentScore
    LEA SI, scoreBuffer
    CALL numToStr
    MOV CX, 5
    LEA SI, scoreBuffer
    MOV BL, 1Ah
    CALL printText
    MOV DI, 2458
    MOV CX, nextLvlMsgLen
    LEA SI, nextLvlMsg
    MOV BL, 1Bh
    CALL printText
    MOV DI, 2776
    MOV CX, backMenuMsgLen
    LEA SI, backMenuMsg
    MOV BL, 1Ch
    CALL printText
gsWaitLvlChoice:
    MOV AH, 00h
    INT 16h
    CMP AL, 1Bh
    JE gsRetMenu
    CMP AL, 'n'
    JE gsNextLvl
    CMP AL, 'N'
    JE gsNextLvl
    JMP gsWaitLvlChoice
gsRetMenu:
    JMP gsExitToMenu
gsNextLvl:
    INC WORD PTR currentLevel

    JMP GameScreen
gsWinScreen:
    ; Victory Fanfare!
    MOV BX, 4000
    MOV CX, 2
    CALL playBeep
    CALL gsWinShortDelay
    MOV BX, 3000
    MOV CX, 2
    CALL playBeep
    CALL gsWinShortDelay
    MOV BX, 2000
    MOV CX, 2
    CALL playBeep
    CALL gsWinShortDelay
    MOV BX, 1500
    MOV CX, 2
    CALL playBeep
    CALL gsWinShortDelay
    MOV BX, 1000
    MOV CX, 4
    CALL playBeep
    JMP gsWinStartDisp

gsWinShortDelay:
    PUSH CX
    MOV CX, 0FFFFh
gsWSD_1:
    LOOP gsWSD_1
    POP CX
    RET

gsWinStartDisp:
    
    CALL initVideo
    CALL clearScreen
    ; Set background to Dark Blue for win screen
    CALL setVramSeg
    MOV AX, 1020h ; Dark Blue background space
    MOV DI, 0
    MOV CX, 2000
    REP STOSW
    
    CALL drawBoundary
    MOV DI, 1352 ; Row 8, Col 36 (Center "YOU WIN!")
    MOV CX, winMsgLen
    LEA SI, winMsg
    MOV BL, 1Ah
    CALL printText
    MOV DI, 1654 ; Row 10, Col 27 (Center "You conquered all 3 levels!")
    MOV CX, winSubMsgLen
    LEA SI, winSubMsg
    MOV BL, 1Eh
    CALL printText
    MOV DI, 1988 ; Row 12, Col 34 (Center "Score: 00000")
    MOV CX, scoreMsgLen
    LEA SI, scoreMsg
    MOV BL, 1Fh
    CALL printText
    MOV AX, currentScore
    LEA SI, scoreBuffer
    CALL numToStr
    MOV CX, 5
    LEA SI, scoreBuffer
    MOV BL, 1Ah
    CALL printText
    MOV DI, 2448 ; Row 15, Col 24 (Center replay message)
    MOV CX, winReplayMsgLen
    LEA SI, winReplayMsg
    MOV BL, 1Bh
    CALL printText
gsWinWait:
    MOV AH, 00h
    INT 16h
    CMP AL, 1Bh
    JE gsRetMenu
    CMP AL, 'r'
    JE gsWinReplay
    CMP AL, 'R'
    JE gsWinReplay
    JMP gsWinWait
gsWinReplay:
    MOV WORD PTR currentLevel, 1
    MOV WORD PTR lives, 3
    MOV WORD PTR currentScore, 0
    MOV WORD PTR totalLivesLost, 0
    JMP GameScreen
gsDrawBallAndLoop:
    CALL gsDrawBall
    JMP gameLoop
gsGameOver:
    ; "Booooo" descending sound
    MOV BX, 2000
    MOV CX, 5
    CALL playBeep
    MOV BX, 3000
    MOV CX, 5
    CALL playBeep
    MOV BX, 4000
    MOV CX, 8
    CALL playBeep
    MOV BX, 5000
    MOV CX, 10
    CALL playBeep
    
    MOV AH, 3Dh
    MOV AL, 0
    LEA DX, soundFileName
    INT 21h
    JC gsGO_NoFile
    
    MOV BX, AX
    PUSH BX
    MOV BX, 100
    MOV CX, 50
    CALL playBeep
    POP BX
    
    MOV AH, 3Eh
    INT 21h
gsGO_NoFile:
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    MOV DI, 1510
    MOV CX, gameOverMsgLen
    LEA SI, gameOverMsg
    MOV BL, 1Ch
    CALL printText
    
    MOV DI, 1828
    MOV CX, scoreMsgLen
    LEA SI, scoreMsg
    MOV BL, 1Ah
    CALL printText
    MOV AX, currentScore
    LEA SI, scoreBuffer
    CALL numToStr
    MOV CX, 5
    LEA SI, scoreBuffer
    MOV BL, 1Ah
    CALL printText
    
    MOV DI, 2146
    MOV CX, livesLostMsgLen
    LEA SI, livesLostMsg
    MOV BL, 1Ch
    CALL printText
    
    MOV AX, totalLivesLost
    LEA SI, scoreBuffer
    CALL numToStr
    LEA SI, scoreBuffer
    MOV CX, 4
gsGO_skipZero:
    CMP BYTE PTR [SI], '0'
    JNE gsGO_printNum
    INC SI
    LOOP gsGO_skipZero
gsGO_printNum:
    INC CX
    MOV BL, 1Ch
    CALL printText

    MOV DI, 2452
    MOV CX, goQuitMsgLen
    LEA SI, goQuitMsg
    MOV BL, 1Fh
    CALL printText
    MOV DI, 2782
    MOV CX, goReplayMsgLen
    LEA SI, goReplayMsg
    MOV BL, 1Bh
    CALL printText
gsWaitGO:
    MOV AH, 00h
    INT 16h
    CMP AL, 1Bh
    JE gsGOMenu
    CMP AL, 'r'
    JE gsGOReplay
    CMP AL, 'R'
    JE gsGOReplay
    JMP gsWaitGO
gsGOMenu:
    JMP gsExitToMenu
gsGOReplay:
    MOV WORD PTR currentLevel, 1
    MOV WORD PTR lives, 3
    MOV WORD PTR currentScore, 0
    MOV WORD PTR totalLivesLost, 0
    JMP GameScreen
gsPause:
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    MOV DI, 1348
    MOV CX, pauseMsgLen
    LEA SI, pauseMsg
    MOV BL, 1Eh
    CALL printText
    MOV DI, 1662
    MOV CX, livesRemLblLen
    LEA SI, livesRemLbl
    MOV BL, 1Ah
    CALL printText
    MOV AX, lives
    ADD AL, '0'
    MOV AH, 1Ah
    STOSW
    MOV DI, 1982
    MOV CX, resumeMsgLen
    LEA SI, resumeMsg
    MOV BL, 1Bh
    CALL printText
    MOV DI, 2290
    MOV CX, quitMsgLen
    LEA SI, quitMsg
    MOV BL, 1Ch
    CALL printText
gsPauseLoop:
    MOV AH, 00h
    INT 16h
    CMP AL, 'r'
    JE gsPauseResume
    CMP AL, 'R'
    JE gsPauseResume
    CMP AL, 1Bh
    JE gsPauseQuit
    JMP gsPauseLoop
gsPauseResume:
    CALL initVideo
    CALL clearScreen
    CALL setVramSeg
    CALL drawBoundary
    CALL drawBricks
    CALL drawObstacles
    CALL drawHUD
    CALL drawHUDSeparator
    CALL updateHUDScore
    CALL updateHUDLives
    CALL updateHUDLevel
    CALL drawPaddle
    CALL gsDrawBall
    JMP gameLoop
gsPauseQuit:
    JMP gsExitToMenu
; Apply power-up effect
gsApplyPowerUp PROC NEAR
    ; Collect sound
    MOV BX, 700
    MOV CX, 5
    CALL playBeep
    MOV BX, 500
    MOV CX, 5
    CALL playBeep
    MOV AX, puType
    CMP AX, 0
    JE gsPUSlow
    CMP AX, 1
    JE gsPUFast
    CMP AX, 2
    JE gsPULife
    JMP gsPUWide
gsPUSlow:
    MOV WORD PTR ballSpeedBase, 7
    MOV WORD PTR puActiveEffect, 1
    MOV WORD PTR puEffectTimer, 200
    MOV WORD PTR puMsgTimer, 100
    CALL setVramSeg
    MOV DI, 3362
    MOV CX, puSlowMsgLen
    LEA SI, puSlowMsg
    MOV BL, 09h
    CALL printText
    RET
gsPUFast:
    MOV WORD PTR ballSpeedBase, 3
    MOV WORD PTR puActiveEffect, 2
    MOV WORD PTR puEffectTimer, 200
    MOV WORD PTR puMsgTimer, 100
    CALL setVramSeg
    MOV DI, 3362
    MOV CX, puFastMsgLen
    LEA SI, puFastMsg
    MOV BL, 0Ch
    CALL printText
    RET
gsPULife:
    CMP WORD PTR lives, 9
    JAE gsPULifeMax
    INC WORD PTR lives
gsPULifeMax:
    CALL updateHUDLives
    MOV WORD PTR puMsgTimer, 100
    CALL setVramSeg
    MOV DI, 3362
    MOV CX, puLifeMsgLen
    LEA SI, puLifeMsg
    MOV BL, 0Ah
    CALL printText
    RET
gsPUWide:
    CALL gsErasePaddle
    MOV WORD PTR paddleWidth, 14
    MOV WORD PTR puActiveEffect, 3
    MOV WORD PTR puEffectTimer, 250
    MOV WORD PTR puMsgTimer, 100
    MOV AX, 65
    CMP paddleCol, AX
    JLE gsPUWideOK
    MOV paddleCol, AX
gsPUWideOK:
    CALL drawPaddle
    CALL setVramSeg
    MOV DI, 3362
    MOV CX, puWideMsgLen
    LEA SI, puWideMsg
    MOV BL, 0Bh
    CALL printText
    RET
gsApplyPowerUp ENDP
; Ball draw/erase
; gsRestoreCell - restore a vacated ball cell to its underlying content.
; IN: AX = column (0-79), DX = screen row (0-24), DI = VRAM offset
; Writes a live-brick block (with its row color) if the cell belongs to an
; intact brick, otherwise writes blank blue space (1020h).
; Preserves AX, BX, CX, DX, SI (all restored on exit).
gsRestoreCell PROC NEAR
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    ; --- compute brick row r = screenRow - 3 ---
    MOV BX, DX
    SUB BX, 3
    JL grcSpace                 ; above the brick field
    CMP BX, activeRows
    JGE grcSpace                ; below the brick field
    ; --- column within field: rc = col - 5 ---
    MOV CX, AX
    SUB CX, 5
    JL grcSpace
    ; --- b = rc / 7 , offset = rc mod 7 (offset 6 is the gap) ---
    MOV AX, CX
    XOR DX, DX
    MOV SI, 7
    DIV SI                      ; AX = b , DX = offset
    CMP DX, 6
    JE grcSpace
    CMP AX, 10
    JGE grcSpace
    ; --- state index = r*10 + b ; keep r on stack for the color lookup ---
    PUSH BX                     ; [top] = r
    PUSH AX                     ; save b
    MOV AX, BX                  ; r
    MOV CX, 10
    MUL CX                      ; AX = r*10  (DX = 0)
    POP CX                      ; CX = b
    ADD AX, CX                  ; AX = state index
    MOV SI, AX
    MOV BX, OFFSET brickState
    ADD BX, SI
    MOV AL, [BX]                ; brick state byte
    POP BX                      ; BX = r  (restored from stack)
    CMP AL, 1
    JE grcNormal
    CMP AL, 2
    JE grcUnbreak
    JMP grcSpace
grcNormal:
    ; color = brickColours[r]
    MOV SI, OFFSET brickColours
    ADD SI, BX
    MOV AH, [SI]                ; AH = color
    MOV AL, 0DBh                ; AL = block char
    MOV ES:[DI], AX
    JMP grcDone
grcUnbreak:
    MOV AX, 18DBh               ; gray block (unbreakable)
    MOV ES:[DI], AX
    JMP grcDone
grcSpace:
    MOV AX, 1020h               ; blank blue space
    MOV ES:[DI], AX
grcDone:
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
gsRestoreCell ENDP

gsEraseBall PROC NEAR
    CALL setVramSeg
    
    ; 1. Erase oldest shadow (pos -2)
    MOV AX, prevBallY2
    MOV BX, 80
    MUL BX
    ADD AX, prevBallX2
    SHL AX, 1
    MOV DI, AX
    
    ; Restore separator or obstacles or erase to space
    CMP WORD PTR prevBallY2, 2
    JE gsRestSep2
    CMP WORD PTR prevBallY2, 11
    JE gsErsObs11
    CMP WORD PTR prevBallY2, 14
    JE gsErsObs14
    JMP gsErsSpace2
gsRestSep2:
    MOV WORD PTR ES:[DI], 1ECDh
    JMP gsShiftHist
gsErsObs11:
    CMP WORD PTR currentLevel, 3
    JNE gsErsSpace2
    MOV AX, prevBallX2
    CMP AX, 20
    JL gsErsSpace2
    CMP AX, 25
    JL gsRestObs2
    CMP AX, 55
    JL gsErsSpace2
    CMP AX, 60
    JGE gsErsSpace2
gsRestObs2:
    MOV WORD PTR ES:[DI], 18B2h
    JMP gsShiftHist
gsErsObs14:
    CMP WORD PTR currentLevel, 3
    JNE gsErsSpace2
    MOV AX, prevBallX2
    CMP AX, 35
    JL gsErsSpace2
    CMP AX, 45
    JGE gsErsSpace2
    MOV WORD PTR ES:[DI], 18B2h
    JMP gsShiftHist
gsErsSpace2:
    MOV AX, prevBallX2
    MOV DX, prevBallY2
    CALL gsRestoreCell
    JMP gsShiftHist

gsShiftHist:
    ; Update history
    MOV AX, prevBallX
    MOV prevBallX2, AX
    MOV AX, prevBallY
    MOV prevBallY2, AX
    
    MOV AX, ballX
    MOV prevBallX, AX
    MOV AX, ballY
    MOV prevBallY, AX

    ; 2. Erase the ball at its last position (prev1)
    ; This position will then be replaced by Shadow 1
    MOV AX, prevBallY
    MOV BX, 80
    MUL BX
    ADD AX, prevBallX
    SHL AX, 1
    MOV DI, AX
    
    CMP WORD PTR prevBallY, 2
    JE gsRestSep1
    CMP WORD PTR prevBallY, 11
    JE gsErsObs11_1
    CMP WORD PTR prevBallY, 14
    JE gsErsObs14_1
gsErsSpace1:
    MOV AX, prevBallX
    MOV DX, prevBallY
    CALL gsRestoreCell
    JMP gsDrawTrail1
gsRestSep1:
    MOV WORD PTR ES:[DI], 1ECDh
    JMP gsDrawTrail1
gsErsObs11_1:
    CMP WORD PTR currentLevel, 3
    JNE gsErsSpace1
    MOV AX, prevBallX
    CMP AX, 20
    JL gsErsSpace1
    CMP AX, 25
    JL gsRestObs1
    CMP AX, 55
    JL gsErsSpace1
    CMP AX, 60
    JGE gsErsSpace1
gsRestObs1:
    MOV WORD PTR ES:[DI], 18B2h
    JMP gsDrawTrail1
gsErsObs14_1:
    CMP WORD PTR currentLevel, 3
    JNE gsErsSpace1
    MOV AX, prevBallX
    CMP AX, 35
    JL gsErsSpace1
    CMP AX, 45
    JGE gsErsSpace1
    MOV WORD PTR ES:[DI], 18B2h

gsDrawTrail1:
    ; 3. Draw Shadow 1 (Cyan)
    ; Skip if in HUD zone (< 3)
    CMP WORD PTR prevBallY, 3
    JL gsDoTrail2
    MOV AX, prevBallY
    MOV BX, 80
    MUL BX
    ADD AX, prevBallX
    SHL AX, 1
    MOV DI, AX
    ; ONLY draw if the cell is currently a SPACE
    ; This automatically protects bricks, obstacles, and borders
    MOV AX, ES:[DI]
    CMP AL, ' '
    JNE gsDoTrail2
    MOV AX, 1307h ; Cyan bullet on blue
    MOV ES:[DI], AX

gsDoTrail2:
    ; 4. Draw Shadow 2 (Light Blue)
    ; Skip if in HUD zone (< 3)
    CMP WORD PTR prevBallY2, 3
    JL gsDoneErase
    MOV AX, prevBallY2
    MOV BX, 80
    MUL BX
    ADD AX, prevBallX2
    SHL AX, 1
    MOV DI, AX
    ; ONLY draw if the cell is currently a SPACE
    MOV AX, ES:[DI]
    CMP AL, ' '
    JNE gsDoneErase
    MOV AX, 1907h ; Light Blue bullet on blue
    MOV ES:[DI], AX

gsDoneErase:
    RET
gsEraseBall ENDP
gsDrawBall PROC NEAR
    CALL setVramSeg
    MOV AX, ballY
    MOV BX, 80
    MUL BX
    ADD AX, ballX
    SHL AX, 1
    MOV DI, AX
    MOV AL, 09h ; Hollow Circle (Thick ball)
    MOV AH, 1Bh ; Lt Cyan on Blue
    MOV ES:[DI], AX
    RET
gsDrawBall ENDP
gsErasePaddle PROC NEAR
    CALL setVramSeg
    MOV AX, 23
    MOV BX, 80
    MUL BX
    ADD AX, paddleCol
    SHL AX, 1
    MOV DI, AX
    MOV AL, ' '
    MOV AH, 10h
    ; Calculate safe width to erase without wrapping to next row
    MOV CX, 79
    SUB CX, paddleCol
    CMP CX, 14
    JGE gsSafeWidth
    ; If near right edge, CX is already <= 14, keep it
    JMP gsDoErase
gsSafeWidth:
    MOV CX, 14
gsDoErase:
    REP STOSW
    RET
gsErasePaddle ENDP
gsExitToMenu:
    RET
GameScreen ENDP
END