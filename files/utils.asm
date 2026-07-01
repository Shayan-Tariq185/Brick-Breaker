.model small
.stack 100h

PUBLIC printText
PUBLIC numToStr
PUBLIC clearVramRow
PUBLIC randNum
PUBLIC playBeep

EXTRN randSeed : WORD

.code

; Writes string to VRAM. IN: SI=str, CX=cnt, DI=offset, BL=color
printText PROC NEAR
ptLoop:
    LODSB
    MOV AH, BL
    STOSW
    LOOP ptLoop
    RET
printText ENDP

; Converts AX to 5-char ASCII at [SI]
numToStr PROC NEAR
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI

    MOV BX, 10
    ADD SI, 4
    MOV CX, 5
fillZeroes:
    MOV BYTE PTR [SI], '0'
    DEC SI
    LOOP fillZeroes
    ADD SI, 5

convertLoop:
    XOR DX, DX
    DIV BX
    ADD DL, '0'
    MOV [SI], DL
    DEC SI
    CMP AX, 0
    JNZ convertLoop

    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
numToStr ENDP

; Clears 80-char VRAM row. IN: DI=row*160
clearVramRow PROC NEAR
    PUSH AX
    PUSH CX
    MOV AL, ' '
    MOV AH, 10h
    MOV CX, 80
    REP STOSW
    POP CX
    POP AX
    RET
clearVramRow ENDP

; Linear congruential PRNG: seed = seed * 25173 + 13849
; Returns pseudo-random number in AX
randNum PROC NEAR
    PUSH BX
    PUSH DX
    MOV AX, randSeed
    MOV BX, 25173
    MUL BX
    ADD AX, 13849
    MOV randSeed, AX
    POP DX
    POP BX
    RET
randNum ENDP

; Play a short beep via PC speaker
; IN: BX = frequency divisor (lower = higher pitch), CX = duration loops
playBeep PROC NEAR
    PUSH AX
    PUSH DX
    PUSH CX

    ; Set up PIT channel 2 for sound
    MOV AL, 0B6h
    OUT 43h, AL
    MOV AX, BX
    OUT 42h, AL
    MOV AL, AH
    OUT 42h, AL

    ; Turn on speaker
    IN AL, 61h
    OR AL, 03h
    OUT 61h, AL

    ; Delay loop
    POP CX
pbDelay:
    PUSH CX
    MOV CX, 0FFFFh
pbInner:
    LOOP pbInner
    POP CX
    LOOP pbDelay

    ; Turn off speaker
    IN AL, 61h
    AND AL, 0FCh
    OUT 61h, AL

    POP DX
    POP AX
    RET
playBeep ENDP

END
