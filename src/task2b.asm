%include "src/asm_io.inc"

section .data
sum_msg db "Sum of 1..100 = ",0

section .bss
array resd 100

section .text
global asm_main
asm_main:
    ; Initialize array with 1..100
    mov ecx, 100
    mov ebx, 1
    mov edi, array
.init_loop:
    mov [edi], ebx
    add edi, 4
    inc ebx
    loop .init_loop

    ; Sum array
    mov ecx, 100
    mov edi, array
    xor eax, eax
.sum_loop:
    add eax, [edi]
    add edi, 4
    loop .sum_loop

    ; Print result
    mov ebx, eax
    mov eax, sum_msg
    call print_string
    mov eax, ebx
    call print_int
    call print_nl

    mov eax, 0
    ret