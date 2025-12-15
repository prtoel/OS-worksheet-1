# OS Worksheet 1
```bash
## Project Structure

OS-worksheet-1/
├── src/
│   ├── asm_io.asm / asm_io.inc   # I/O support routines
│   ├── driver.c                  # C driver for main()
│   ├── task1.asm                 # Task 1: arithmetic
│   ├── task2a.asm                # Task 2a: welcome message loop
│   ├── task2b.asm                # Task 2b: array sum (1–100)
│   ├── task2c.asm                # Task 2c: range sum
├── Makefile                      # Task 3: build automation
└── README.md                     # Task 4: documentation


// After make has bean run in the terminal then a few more files will appear in the folder this is just to be able to automate and run the tasks to remove the extra files theres no need to manually deleate them as simply runing make clean will restore the file layout to the original :

## How to Build
bash:
cd OS-worksheet-1

this will put you into the correct place
-eliah2.molinahernija@live.uwe.ac.uk@csctcloud:~/OS-worksheet-1$

bash: 
make

This will compile and link all tasks into executables:
- `task1
- `task2a
- `task2b
- `task2c

---

## How to Run
Execute each task directly:
bash
./task1
./task2a
./task2b
./task2c


---

## Clean Up
Remove all executables and object files:
bash
make

## Tasks

------------------------------------------------------------------------------------------------------------------

### Task 1 — Arithmetic
Adds **5 + 7** and prints the result.

**Code (task1.asm):**
asm
%include "src/asm_io.inc"

section .text
global asm_main
asm_main:
    mov eax, 5
    add eax, 7
    call print_int
    call print_nl
    mov eax, 0
    ret


**Expected output:**

12


------------------------------------------------------------------------------------------------------------------

### Task 2 — Loops and Conditionals

#### Task 2a — Welcome Message Loop
- Asks for a name and a number.  
- Validates that the number is between **50 and 100**.  
- Prints a welcome message with the name that many times.  
- Prints an error message if invalid.

**Code (task2a.asm):**
asm
%include "src/asm_io.inc"

section .data
prompt_name db "Enter your name: ",0
prompt_num  db "Enter number (50-100): ",0
error_msg   db "Number must be between 50 and 100",0
welcome_msg db "Welcome, ",0

section .bss
name resb 64
name_len resd 1
num  resd 1

section .text
global asm_main
asm_main:
    mov eax, prompt_name
    call print_string

    mov edi, name
    xor ecx, ecx
.read_loop:
    call read_char
    cmp al, 10
    je .name_done
    cmp ecx, 63
    jae .name_done
    mov [edi], al
    inc edi
    inc ecx
    jmp .read_loop
.name_done:
    mov byte [edi], 0
    mov [name_len], ecx

    mov eax, prompt_num
    call print_string
    call read_int
    mov [num], eax

    cmp eax, 50
    jl .invalid
    cmp eax, 100
    jg .invalid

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


---------------------------------------------------------------------------------------------------------------------

#### Task 2b — Array Sum
- Defines an array of 100 elements.  
- Initializes with numbers **1 to 100**.  
- Sums the array and outputs the result.

**Code (task2b.asm):**
asm
%include "src/asm_io.inc"

section .data
sum_msg db "Sum of 1..100 = ",0

section .bss
array resd 100

section .text
global asm_main
asm_main:
    mov ecx, 100
    mov ebx, 1
    mov edi, array
.init_loop:
    mov [edi], ebx
    add edi, 4
    inc ebx
    loop .init_loop

    mov ecx, 100
    mov edi, array
    xor eax, eax
.sum_loop:
    add eax, [edi]
    add edi, 4
    loop .sum_loop

    mov ebx, eax
    mov eax, sum_msg
    call print_string
    mov eax, ebx
    call print_int
    call print_nl

    mov eax, 0
    ret


**Expected output:**

Sum of 1..100 = 5050


---------------------------------------------------------------------------------------------------------------------

#### Task 2c — Range Sum
- Extends Task 2b.  
- Asks the user for a start and end index.  
- Validates the range (1–100, start ≤ end).  
- Outputs the sum of that range.

**Code (task2c.asm):**
asm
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
    mov ecx, 100
    mov ebx, 1
    mov edi, array
.init_loop:
    mov [edi], ebx
    add edi, 4
    inc ebx
    loop .init_loop

    mov eax, prompt_start
    call print_string
    call read_int
    mov [start], eax

    mov eax, prompt_end
    call print_string
    call read_int
    mov [end], eax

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

    mov ecx, ebx
    sub ecx, eax
    inc ecx
    mov edi, array
    dec eax
    imul eax, 4
    add edi, eax
    xor eax, eax
.sum_loop:
    add eax, [edi]
    add edi, 4
    loop .sum_loop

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


**Example run:**

Enter start (1-100): 10
Enter end (1-100): 20
Sum of range = 165


---------------------------------------------------------------------------------------------------------------------

### Task 3 — Makefile
Automates building all tasks. Provides `all` and `clean` rules.

**Code (Makefile):**
makefile
NASM = nasm
NASMFLAGS = -f elf
CC = gcc
CFLAGS = -m32 -Wall -fno-pie
LD = gcc
LDFLAGS = -m32 -no-pie

SRC = src

all: task1 task2a task2b task2c

task1: $(SRC)/task1.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(LD) $(LDFLAGS) -o $@ $^

task2a: $(SRC)/task2a.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(LD) $(LDFLAGS) -o $@ $^

task2b: $(SRC)/task2b.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(LD) $(LDFLAGS) -o $@ $^

task2c: $(SRC)/task2c.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(LD) $(LDFLAGS) -o $@ $^

$(SRC)/%.o: $(SRC)/%.asm
	$(NASM) $(NASMFLAGS) $< -o $@

$(SRC)/%.o: $(SRC)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(SRC)/*.o task1 task2a task2b task2c


---------------------------------------------------------------------------------------------------------------------

### Task 4 — Documentation
This README file explains the project, tasks, build/run instructions, and expected outputs.

---------------------------------------------------------------------------------------------------------------------