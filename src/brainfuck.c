typedef unsigned char u8;

__attribute__((section(".text.bf_main"), used, noinline))
int bf_main(char *p, u8 *mem) {
    u8 *m = mem;

    for (; *p; ++p)
        switch (*p) {
        case '>': ++m; break;
        case '<': --m; break;
        case '+': ++*m; break;
        case '-': --*m; break;

        case '.': {
            long r;
            asm volatile("syscall"
                : "=a"(r)
                : "0"(1L), "D"(1L), "S"(m), "d"(1L)
                : "rcx", "r11", "memory");
            break;
        }

        case ',': {
            long r;
            asm volatile("syscall"
                : "=a"(r)
                : "0"(0L), "D"(0L), "S"(m), "d"(1L)
                : "rcx", "r11", "memory");
            *m = r == 1 ? *m : 255;
            break;
        }

        case '[':
            if (!*m) {
                int d = 1;
                do {
                    ++p;
                    d += (*p == '[') - (*p == ']');
                } while (d);
            }
            break;

        case ']':
            if (*m) {
                int d = 1;
                do {
                    --p;
                    d += (*p == ']') - (*p == '[');
                } while (d);
            }
            break;
        }

    return 0;
}
