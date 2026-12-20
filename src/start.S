        .intel_syntax noprefix
        .global _start
        .section .text

_start:
        xor ebp, ebp
        mov rdi, [rsp + 16]
        lea rsi, [rip + mem]
        and rsp, -16
        call bf_main

        mov edi, eax
        mov eax, 60
        syscall

        .section .bss
mem:
        .skip 30000

