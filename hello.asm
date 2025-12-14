INCLUDE Irvine32.inc

.data
    promptA byte "Enter first integer (A): ", 0
    promptB byte "Enter second integer (B): ", 0

    equalMsg  byte "A is equal to B. Sum = ", 0
    lessMsg   byte "A is less than B. Product = ", 0
    greaterMsg byte "A is greater than B. Difference (A - B) = ", 0

    A dword ?
    B dword ?

.code
main PROC
    
    mov edx, OFFSET promptA ; Prompt for A
    call WriteString
    call ReadInt
    mov A, eax   
    mov edx, OFFSET promptB  ; Prompt for B
    call WriteString
    call ReadInt
    mov B, eax

    mov eax, A
    mov ebx, B
    cmp eax, ebx ; Compare A and B
    je EqualCase
    jl LessCase
    jg GreaterCase

    jmp Done ; just in case

EqualCase:
    add eax, ebx              ; sum = A + B
    mov edx, OFFSET equalMsg
    call WriteString
    call WriteInt
    call Crlf
    jmp Done

LessCase:
    mov eax, A
    mov ebx, B
    imul ebx                  ; product = A * B
    mov edx, OFFSET lessMsg
    call WriteString
    call WriteInt
    call Crlf
    jmp Done
GreaterCase:
    mov eax, A
    mov ebx, B
    sub eax, ebx              ; difference = A - B
    mov edx, OFFSET greaterMsg
    call WriteString
    call WriteInt
    call Crlf
    jmp Done

Done:
    exit
main ENDP

END main
