               bits       64                 
               default    rel                

               section    .text              
               global     _start             

_start:        xor        ebp, ebp           
               mov        rdi, [rsp + 16]    ; argv[1] = Brainfuck source
               lea        rsi, [rel tape]    ; Second argument = tape
               and        rsp, -16           ; Align stack
               call       bf_payload         ; Run interpreter

               mov        edi, eax           ; Exit with interpreter return
               mov        eax, 60            
               syscall                       

               align      16                 

bf_payload:    incbin     "build/bf.bin"           

               section    .bss               
               align      16                 

tape:          resb       30000              
