CROSS ?= arm-none-eabi-
CC = $(CROSS)gcc

CFLAGS = -mbig-endian -mcpu=arm926ej-s -mthumb -mthumb-interwork -Os -std=c11 \
         -ffreestanding -fno-builtin -fno-tree-loop-distribute-patterns \
         -fomit-frame-pointer -fno-jump-tables -ffunction-sections -Wall -Wextra -Wno-unused-parameter
LDFLAGS = -mbig-endian -nostdlib -nostartfiles -T link.ld -Wl,--gc-sections \
          -Wl,-EB -Wl,-Map,eth.map

OBJS = start.o eth.o rtl8152.o

all: eth-rtl8152.app

eth.elf: $(OBJS) link.ld
	$(CC) $(LDFLAGS) -o $@ $(OBJS)

eth-rtl8152.app: eth.elf ../tools/mkiosmod.py
	python3 ../tools/mkiosmod.py $< $@ --pid 8 --prio 0x40 --stack main_stack:0x1000

start.o: start.S
	$(CC) $(CFLAGS) -marm -c $< -o $@

eth.o: eth.c ios.h ../proto/rtl8152.h
	$(CC) $(CFLAGS) -c $< -o $@

rtl8152.o: ../proto/rtl8152.c ../proto/rtl8152.h
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f *.o eth.elf eth.map eth-rtl8152.app

.PHONY: all clean
