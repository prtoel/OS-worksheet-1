# Makefile for OS Worksheet 1

NASM = nasm
NASMFLAGS = -f elf
CC = gcc
CFLAGS = -m32 -Wall -fno-pie
LD = gcc
LDFLAGS = -m32 -no-pie

SRC = src

# Default rule
all: task1 task2a task2b task2c

# Link tasks
task1: $(SRC)/task1.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(LD) $(LDFLAGS) -o $@ $^

task2a: $(SRC)/task2a.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(LD) $(LDFLAGS) -o $@ $^

task2b: $(SRC)/task2b.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(LD) $(LDFLAGS) -o $@ $^

task2c: $(SRC)/task2c.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(LD) $(LDFLAGS) -o $@ $^

# Compile rules
$(SRC)/%.o: $(SRC)/%.asm
	$(NASM) $(NASMFLAGS) $< -o $@

$(SRC)/%.o: $(SRC)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean
clean:
	rm -f $(SRC)/*.o task1 task2a task2b task2c