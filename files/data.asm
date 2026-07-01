.model small
.stack 100h

PUBLIC gameTitle, titleLen, titleCol
PUBLIC continueMsg, continueMsgLen
PUBLIC enterNameMsg, enterNameMsgLen
PUBLIC emptyNameMsg, emptyNameMsgLen
PUBLIC playerName, nameLen
PUBLIC charB, charR, charI, charC, charK, charE, charA
PUBLIC welcomeStr, welcomeLen

PUBLIC opt1, opt1Len
PUBLIC opt2, opt2Len
PUBLIC opt3, opt3Len
PUBLIC opt4, opt4Len
PUBLIC selectedOpt
PUBLIC selectedLevel
PUBLIC lvlTitle, lvlTitleLen
PUBLIC lvlPrompt, lvlPromptLen
PUBLIC lvlOpt1, lvlOpt1Len
PUBLIC lvlOpt2, lvlOpt2Len
PUBLIC lvlOpt3, lvlOpt3Len
PUBLIC lvlBackMsg, lvlBackMsgLen
PUBLIC mainMenuTitle, mainMenuTitleLen
PUBLIC mainMenuTitleCol
PUBLIC scoreMsg, scoreMsgLen

PUBLIC instrTitle, instrTitleLen
PUBLIC instrLine1, instrLine1Len
PUBLIC instrLine2, instrLine2Len
PUBLIC instrLine3, instrLine3Len
PUBLIC instrLine4, instrLine4Len
PUBLIC instrLine5, instrLine5Len
PUBLIC instrReturnMsg, instrReturnMsgLen

PUBLIC hsTitle, hsTitleLen
PUBLIC hsHeader, hsHeaderLen
PUBLIC playerNamesArr, playerScoresArr, playerCount
PUBLIC filename

PUBLIC hudScoreStr, hudScoreLen
PUBLIC hudLivesStr, hudLivesLen
PUBLIC hudLevelStr, hudLevelLen
PUBLIC hudNameLbl, hudNameLblLen

PUBLIC paddleCol, paddleWidth
PUBLIC ballX, ballY, ballDX, ballDY, ballTimer
PUBLIC lives, currentScore, scoreBuffer
PUBLIC currentLevel, ballSpeedBase
PUBLIC totalLivesLost, activeRows

PUBLIC gameOverMsg, gameOverMsgLen
PUBLIC goQuitMsg, goQuitMsgLen
PUBLIC goReplayMsg, goReplayMsgLen
PUBLIC pauseMsg, pauseMsgLen
PUBLIC resumeMsg, resumeMsgLen
PUBLIC quitMsg, quitMsgLen
PUBLIC lifeLostMsg, lifeLostMsgLen
PUBLIC livesRemLbl, livesRemLblLen
PUBLIC livesLostMsg, livesLostMsgLen

PUBLIC congratsMsg, congratsMsgLen
PUBLIC lvlClearMsg, lvlClearMsgLen
PUBLIC lvlClearNum
PUBLIC nextLvlMsg, nextLvlMsgLen
PUBLIC backMenuMsg, backMenuMsgLen

PUBLIC winMsg, winMsgLen
PUBLIC winSubMsg, winSubMsgLen
PUBLIC winReplayMsg, winReplayMsgLen
PUBLIC soundFileName

; Brick state: 5 rows x 10 bricks, 1 byte each (1=alive, 0=dead)
PUBLIC brickState

; Power-up system
PUBLIC puActive, puX, puY, puType, puTimer
PUBLIC puFastMsg, puFastMsgLen
PUBLIC puSlowMsg, puSlowMsgLen
PUBLIC puLifeMsg, puLifeMsgLen
PUBLIC puWideMsg, puWideMsgLen
PUBLIC puShrinkMsg, puShrinkMsgLen
PUBLIC puActiveEffect, puEffectTimer, puMsgTimer
PUBLIC puChars, puColors

; Random seed
PUBLIC randSeed

; Animation
PUBLIC prevBallX, prevBallY, prevBallX2, prevBallY2

.data

;  Home Screen 
gameTitle db 'B','R','I','C','K',' ','B','R','E','A','K','E','R'
titleLen equ $ - gameTitle
titleCol db 1Ch,1Eh,1Ah,1Bh,19h,10h,1Dh,1Ch,1Eh,1Ah,1Bh,19h,1Dh

continueMsg db 'Press ENTER to start...'
continueMsgLen equ $ - continueMsg

;  Name Entry 
enterNameMsg db 'Enter your name:'
enterNameMsgLen equ $ - enterNameMsg

emptyNameMsg db 'Name cannot be empty!'
emptyNameMsgLen equ $ - emptyNameMsg

playerName db 15 dup(' ')
nameLen dw 0

welcomeStr db 'Welcome, '
welcomeLen equ $ - welcomeStr

;  Main Menu 
mainMenuTitle db 'M','A','I','N',' ','M','E','N','U'
mainMenuTitleLen equ $ - mainMenuTitle
mainMenuTitleCol db 1Ch,1Eh,1Ah,1Bh,19h,1Dh,1Ch,1Eh,1Ah

opt1 db '      Start      '
opt1Len equ $ - opt1
opt2 db '  Instructions   '
opt2Len equ $ - opt2
opt3 db '   High Scores   '
opt3Len equ $ - opt3
opt4 db '      Exit       '
opt4Len equ $ - opt4

selectedOpt db 0
selectedLevel db 0

; --- Level Select Screen ---
lvlTitle db 'SELECT LEVEL'
lvlTitleLen equ $ - lvlTitle
lvlPrompt db 'Choose a level to play:'
lvlPromptLen equ $ - lvlPrompt
lvlOpt1 db '     Level 1     '
lvlOpt1Len equ $ - lvlOpt1
lvlOpt2 db '     Level 2     '
lvlOpt2Len equ $ - lvlOpt2
lvlOpt3 db '     Level 3     '
lvlOpt3Len equ $ - lvlOpt3
lvlBackMsg db 'Right-click or ESC to go back...'
lvlBackMsgLen equ $ - lvlBackMsg

scoreMsg db 'Score: '
scoreMsgLen equ $ - scoreMsg

;  Instructions 
instrTitle db 'INSTRUCTIONS'
instrTitleLen equ $ - instrTitle

instrLine1 db 'Use LEFT/RIGHT arrow keys or A/D to move the paddle.'
instrLine1Len equ $ - instrLine1

instrLine2 db 'Prevent the ball from falling below your paddle.'
instrLine2Len equ $ - instrLine2

instrLine3 db 'Break all the bricks to clear the level.'
instrLine3Len equ $ - instrLine3

instrLine4 db 'Collect falling power-ups for bonuses!'
instrLine4Len equ $ - instrLine4

instrLine5 db 'Press P to pause. 3 levels of increasing difficulty.'
instrLine5Len equ $ - instrLine5

instrReturnMsg db 'Press any key to return to the main menu...'
instrReturnMsgLen equ $ - instrReturnMsg

;  High Scores 
hsTitle db 'H','I','G','H',' ','S','C','O','R','E','S'
hsTitleLen equ $ - hsTitle

hsHeader db 'RANK      NAME                SCORE'
hsHeaderLen equ $ - hsHeader

filename db 'scores.dat', 0
playerNamesArr db 1500 dup(' ')
playerScoresArr dw 100 dup(0)
playerCount dw 0

;  Game HUD 
hudScoreStr db 'SCORE: 00000'
hudScoreLen equ $ - hudScoreStr

hudLivesStr db 'LIVES: 3'
hudLivesLen equ $ - hudLivesStr

hudLevelStr db 'LEVEL: 1'
hudLevelLen equ $ - hudLevelStr

; "NAME: " label for in-game HUD (player name printed after it)
hudNameLbl db 'NAME: '
hudNameLblLen equ $ - hudNameLbl

;  Game State 
paddleCol dw 35
paddleWidth dw 10
ballX dw 40
ballY dw 22
ballDX dw 1
ballDY dw -1
ballSpeedBase dw 4
ballTimer dw 0
activeRows dw 5
lives dw 3
currentScore dw 0
scoreBuffer db '00000'
currentLevel dw 1
totalLivesLost dw 0
prevBallX dw 40         ; previous ball X for trail effect
prevBallY dw 20         ; previous ball Y for trail effect
prevBallX2 dw 40
prevBallY2 dw 20

;  Brick State 
; Row-major: brickState[row*10 + col], 1 = alive, 0 = dead
; 5 rows x 10 bricks = 50 bytes
brickState db 100 dup(1)

;  Power-Up System 
puActive dw 0           ; 1 = power-up is falling on screen
puX dw 0                ; column of falling power-up
puY dw 0                ; row of falling power-up
puType dw 0             ; 0=fast, 1=slow, 2=life, 3=wide, 4=shrink
puTimer dw 0            ; timer for fall speed
puActiveEffect dw 0     ; currently active effect type (0=none, 1=fast, 2=slow, 3=wide, 4=shrink)
puEffectTimer dw 0      ; ticks remaining for active effect
puMsgTimer dw 0         ; ticks remaining for power-up notification message

; Power-up display characters and colors
puChars  db 0Fh, 0Fh, 03h, 1Dh, 1Dh
puColors db 0Ch, 09h, 0Ah, 0Bh, 0Eh  ; red, blue, green, cyan, yellow

; Power-up notification messages
puFastMsg db ' FAST BALL! '
puFastMsgLen equ $ - puFastMsg
puSlowMsg db ' SLOW BALL! '
puSlowMsgLen equ $ - puSlowMsg
puLifeMsg db ' EXTRA LIFE! '
puLifeMsgLen equ $ - puLifeMsg
puWideMsg db ' WIDE PADDLE! '
puWideMsgLen equ $ - puWideMsg
puShrinkMsg db ' NARROW PADDLE! '
puShrinkMsgLen equ $ - puShrinkMsg

; Random seed
randSeed dw 12345

;  Game Over / Pause 
gameOverMsg db 'GAME OVER'
gameOverMsgLen equ $ - gameOverMsg

goQuitMsg db 'Press ESC to return to Menu'
goQuitMsgLen equ $ - goQuitMsg

goReplayMsg db 'Press R to Replay'
goReplayMsgLen equ $ - goReplayMsg

pauseMsg db 'GAME PAUSED'
pauseMsgLen equ $ - pauseMsg

resumeMsg db 'Press R to resume'
resumeMsgLen equ $ - resumeMsg

quitMsg db 'Press ESC to quit to Main Menu'
quitMsgLen equ $ - quitMsg

lifeLostMsg db 'Press P to continue'
lifeLostMsgLen equ $ - lifeLostMsg


livesRemLbl db 'Lives Remaining: '
livesRemLblLen equ $ - livesRemLbl

livesLostMsg db 'Lives Lost: '
livesLostMsgLen equ $ - livesLostMsg

congratsMsg db 'CONGRATULATIONS!'
congratsMsgLen equ $ - congratsMsg

lvlClearMsg db 'LEVEL 0  CLEARED'
lvlClearMsgLen equ $ - lvlClearMsg
lvlClearNum equ 6  ; offset of the digit character in lvlClearMsg

nextLvlMsg db 'Press N for Next Level'
nextLvlMsgLen equ $ - nextLvlMsg

backMenuMsg db 'Press ESC for Main Menu'
backMenuMsgLen equ $ - backMenuMsg

; Win screen (after Level 3)
winMsg db 'YOU WIN!'
winMsgLen equ $ - winMsg

winSubMsg db 'You conquered all 3 levels!'
winSubMsgLen equ $ - winSubMsg

winReplayMsg db 'Press R to Replay / ESC for Menu'
winReplayMsgLen equ $ - winReplayMsg

soundFileName db 'gameover_sound.dat', 0

;  Big Title Patterns (5x5 bits) 
charB db 1Eh, 11h, 1Eh, 11h, 1Eh
charR db 1Eh, 11h, 1Eh, 11h, 11h
charI db 0Eh, 04h, 04h, 04h, 0Eh
charC db 1Eh, 10h, 10h, 10h, 1Eh
charK db 11h, 12h, 1Ch, 12h, 11h
charE db 1Fh, 10h, 1Eh, 10h, 1Fh
charA db 0Eh, 11h, 1Fh, 11h, 11h

END