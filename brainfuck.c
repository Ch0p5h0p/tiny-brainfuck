#include <stdint.h>

typedef unsigned char u8;

static inline long read(int fd, void *buf, unsigned long n) {
    long ret;
    asm volatile("syscall"
                 : "=a"(ret)
                 : "0"(0L), "D"(fd), "S"(buf), "d"(n)
                 : "rcx", "r11", "memory");
    return ret;
}

static inline long write(int fd, const void *buf, unsigned long n) {
    long ret;
    asm volatile("syscall"
                 : "=a"(ret)
                 : "0"(1L), "D"(fd), "S"(buf), "d"(n)
                 : "rcx", "r11", "memory");
    return ret;
}

__attribute__((noreturn)) static inline void exit(int status) {
    asm volatile("syscall"
                 :
                 : "a"(60L), "D"((long)status)
                 : "rcx", "r11", "memory");
    __builtin_unreachable();
}

static u8 mem[30000];

// int bf_main(char *p) {
//     u8 *m = mem;
//
//     for (; *p; ++p)
//         switch (*p) {
//         case '>':
//             ++m;
//             break;
//         case '<':
//             --m;
//             break;
//         case '+':
//             ++*m;
//             break;
//         case '-':
//             --*m;
//             break;
//         case '.':
//             write(1, m, 1);
//             break;
//         case ',':
//             *m = read(0, m, 1) == 1 ? *m : 255;
//             break;
//         case '[':
//             if (!*m) {
//                 int d = 1;
//                 do {
//                     ++p;
//                     d += (*p == '[') - (*p == ']');
//                 } while (d);
//             }
//             break;
//
//         case ']':
//             if (*m) {
//                 int d = 1;
//                 do {
//                     --p;
//                     d += (*p == ']') - (*p == '[');
//                 } while (d);
//             }
//             break;
//         }
//     return 0;
// }
int bf_main(char *p) {
    u8 *m = mem;

    while (*p) {
        switch (*p) {
        case '>':
            ++m;
            break;
        case '<':
            --m;
            break;
        case '+':
            ++*m;
            break;
        case '-':
            --*m;
            break;
        case '.':
            write(1, m, 1);
            break;
        case ',':
            *m = read(0, m, 1) == 1 ? *m : 255;
            break;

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
        ++p;
    }
    return 0;
}
