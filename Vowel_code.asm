.MODEL SMALL
.STACK 100h
.DATA
    msg1 DB "Enter a character: $"
    vowelMsg DB 13,10, "It is a vowel.$"
    notVowelMsg DB 13,10, "It is not a vowel.$"

.CODE
main PROC
    MOV AX,@DATA
    MOV DS,AX

    MOV AH,9
    LEA DX,msg1
    INT 21h

    MOV AH,1
    INT 21h       


    CMP AL,'A'
    JE IS_VOWEL
    CMP AL,'E'
    JE IS_VOWEL
    CMP AL,'I'
    JE IS_VOWEL
    CMP AL,'O'
    JE IS_VOWEL
    CMP AL,'U'
    JE IS_VOWEL

    CMP AL,'a'
    JE IS_VOWEL
    CMP AL,'e'
    JE IS_VOWEL
    CMP AL,'i'
    JE IS_VOWEL
    CMP AL,'o'
    JE IS_VOWEL
    CMP AL,'u'
    JE IS_VOWEL

    JMP NOT_VOWEL 

IS_VOWEL:
    MOV AH,9
    LEA DX,vowelMsg
    INT 21h
    JMP EXIT

NOT_VOWEL:
    MOV AH,9
    LEA DX,notVowelMsg
    INT 21h
    JMP EXIT

EXIT:
    MOV AH,4Ch
    INT 21h

main ENDP
END main
