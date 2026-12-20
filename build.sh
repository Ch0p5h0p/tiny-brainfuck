#!/usr/bin/env bash

clang -Oz -fno-jump-tables \
    -ffreestanding -fno-builtin \
    -fno-stack-protector -fno-pie \
    -fno-unwind-tables \
    -fno-asynchronous-unwind-tables \
    -c brainfuck.c -o bf.o

as start.S -o start.o

ld -o bf -e _start start.o bf.o
