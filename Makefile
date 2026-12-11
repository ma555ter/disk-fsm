PYTHON  := python3
NASM    := nasm
CC      := gcc
NASMFLAGS := -f elf64 -g -F dwarf
CFLAGS  := -O2 -Wall -Wextra

.PHONY: all py asm test clean

all: py asm test

py:
$(PYTHON) src/disk_fsm.py

asm:
mkdir -p build
$(NASM) $(NASMFLAGS) src/disk_fsm.asm -o build/disk_fsm.o

test: asm
$(CC) $(CFLAGS) test/test_disk.c build/disk_fsm.o -o build/test_disk
./build/test_disk

clean:
rm -rf build
