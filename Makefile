CC      := clang
LD      := ld
NASM    := nasm
OBJCOPY := objcopy

BUILD   := build
SRC     := src

CFLAGS  := -Oz -ffreestanding -fno-builtin -fno-stack-protector -fomit-frame-pointer -fno-asynchronous-unwind-tables -fno-unwind-tables -fno-pie -fno-jump-tables

LDFLAGS := -nostdlib -static -no-pie -e _start

INTERPRETER := $(BUILD)/brainfuck.o
START       := $(BUILD)/start.o
PAYLOAD     := $(BUILD)/bf.bin
HARNESS     := $(BUILD)/harness.o

.PHONY: all standalone payload harness clean size

all: standalone

$(BUILD):
	mkdir -p $(BUILD)

$(INTERPRETER): $(SRC)/brainfuck.c | $(BUILD)
	$(CC) $(CFLAGS) -ffunction-sections -c $< -o $@

$(START): $(SRC)/start.S | $(BUILD)
	$(CC) -c $< -o $@

standalone: $(BUILD)/bf

$(BUILD)/bf: $(INTERPRETER) $(START)
	$(LD) $(LDFLAGS) $^ -o $@

payload: $(PAYLOAD)

$(PAYLOAD): $(INTERPRETER)
	$(OBJCOPY) -j .text.bf_main -O binary $< $@

harness: $(BUILD)/bf-harness

$(HARNESS): harness/harness.asm $(PAYLOAD) | $(BUILD)
	$(NASM) -f elf64 $< -o $@

$(BUILD)/bf-harness: $(HARNESS) $(PAYLOAD)
	$(LD) -o $@ $(HARNESS)

size: standalone payload harness
	size -A $(BUILD)/bf
	wc -c $(PAYLOAD)
	size -A $(BUILD)/bf-harness

clean-objs:
	find . -name "*.o" | xargs -I {} rm {}
	
clean:
	rm -rf $(BUILD)
