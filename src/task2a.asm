%include "src/asm_io.inc"

section .data
prompt_name db "Enter your name: ",0
prompt_num  db "Enter number (50-100): ",0
error_msg   db "Number must be between 50 and 100",0
welcome_msg db "Welcome, ",0

section .bss
name resb 64        ; buffer for name
name_len resd 1
num  resd 1

section .text
global asm_main
asm_main:
    ; Ask for name
    mov eax, prompt_name
    call print_string

    ; read chars into name until newline or buffer full-1
    mov edi, name
    xor ecx, ecx            ; count = 0
.read_loop:
    call read_char          ; AL = char
    cmp al, 10              ; newline?
    je .name_done
    cmp ecx, 63             ; keep last byte for 0-terminator
    jae .name_done
    mov [edi], al
    inc edi
    inc ecx
    jmp .read_loop
.name_done:
    mov byte [edi], 0
    mov [name_len], ecx

    ; Ask for number
    mov eax, prompt_num
    call print_string
    call read_int
    mov [num], eax

    ; Range check 50..100
    cmp eax, 50
    jl .invalid
    cmp eax, 100
    jg .invalid

    ; Loop printing welcome message
    mov ecx, eax
.loop:
    mov eax, welcome_msg
    call print_string
    mov eax, name
    call print_string
    call print_nl
    loop .loop
    jmp .done

.invalid:
    mov eax, error_msg
    call print_string
    call print_nl

.done:
    mov eax, 0
    ret