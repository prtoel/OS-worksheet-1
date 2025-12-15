%include "src/asm_io.inc"

section .data
prompt_start db "Enter start (1-100): ",0
prompt_end   db "Enter end (1-100): ",0
error_msg    db "Invalid range!",0
sum_msg      db "Sum of range = ",0

section .bss
array resd 100
start resd 1
end   resd 1

section .text
global asm_main
asm_main:
    ; Initialize array 1..100
    mov ecx, 100
    mov ebx, 1
    mov edi, array
.init_loop:
    mov [edi], ebx
    add edi, 4
    inc ebx
    loop .init_loop

    ; Ask for start
    mov eax, prompt_start
    call print_string
    call read_int
    mov [start], eax

    ; Ask for end
    mov eax, prompt_end
    call print_string
    call read_int
    mov [end], eax

    ; Validate: start in [1,100], end in [start,100]
    mov eax, [start]
    cmp eax, 1
    jl .invalid
    cmp eax, 100
    jg .invalid

    mov ebx, [end]
    cmp ebx, eax
    jl .invalid
    cmp ebx, 100
    jg .invalid

    ; Sum range [start..end]
    mov ecx, ebx
    sub ecx, eax
    inc ecx                 ; count = end-start+1
    mov edi, array
    dec eax                 ; zero-based index
    imul eax, 4
    add edi, eax
    xor eax, eax            ; accumulator in EAX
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
    jmp .done

.invalid:
    mov eax, error_msg
    call print_string
    call print_nl

.done:
    mov eax, 0
    ret