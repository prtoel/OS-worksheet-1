global asm_main
extern print_int

section .text
asm_main:
    mov eax, 5            ; Load first number
    mov ebx, 7            ; Load second number
    add eax, ebx          ; Add them: eax = eax + ebx

    push eax              ; Push result to stack
    call print_int        ; Print the result
    add esp, 4            ; Clean up stack

    mov eax, 0            ; Return 0 to C
    ret