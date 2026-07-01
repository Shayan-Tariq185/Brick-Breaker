; COAL Project
; Iteration - 3
; By 
; Muhammad Huzaima (24I-3014)
; Shayan Tariq (24I-3024)
; Hamza Atif (24I-3160)
; Mahrukh Masroor (24I-0778)

.model small
.stack 100h

EXTRN HomeScreen: NEAR
EXTRN NameScreen: NEAR
EXTRN MainMenuScreen: NEAR
EXTRN InstructionsScreen: NEAR
EXTRN HighScoresScreen: NEAR
EXTRN GameScreen: NEAR
EXTRN LevelSelectScreen: NEAR
EXTRN initVideo: NEAR
EXTRN clearScreen: NEAR
EXTRN setVramSeg: NEAR
EXTRN playBeep: NEAR

.data
EXTRN selectedOpt: BYTE
EXTRN selectedLevel: BYTE
EXTRN currentLevel: WORD
EXTRN lives: WORD
EXTRN currentScore: WORD
EXTRN totalLivesLost: WORD

.code

_main PROC NEAR
    MOV AX, @data
    MOV DS, AX
    
    ; Init Mouse
    MOV AX, 0
    INT 33h
    ; Show Mouse
    MOV AX, 1
    INT 33h

    CALL initVideo
    CALL HomeScreen

    CALL NameScreen

mainLoop:
    CALL MainMenuScreen

    CMP BYTE PTR selectedOpt, 0
    JE doStartGame
    CMP BYTE PTR selectedOpt, 1
    JE doInstructions
    CMP BYTE PTR selectedOpt, 2
    JE doHighScores
    CMP BYTE PTR selectedOpt, 3
    JE doExit
    
    ; Selection sound
    MOV BX, 1000
    MOV CX, 1
    CALL playBeep
    
    JMP mainLoop

doStartGame:
    CALL LevelSelectScreen
    CMP BYTE PTR selectedLevel, 0FFh
    JE mainLoop                 ; user backed out
    MOV AL, selectedLevel
    XOR AH, AH
    INC AX                      ; level = selectedLevel + 1
    MOV WORD PTR currentLevel, AX
    MOV WORD PTR lives, 3
    MOV WORD PTR currentScore, 0
    MOV WORD PTR totalLivesLost, 0
    CALL GameScreen
    JMP mainLoop

doInstructions:
    CALL InstructionsScreen
    JMP mainLoop

doHighScores:
    CALL HighScoresScreen
    JMP mainLoop

doExit:
    MOV AX, 0003h
    INT 10h
    MOV AH, 01h
    MOV CX, 0607h
    INT 10h
    MOV AX, 4C00h
    INT 21h

_main ENDP

END _main