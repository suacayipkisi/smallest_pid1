# init.S - the smallest possible PID 1: print a message, then sleep forever
        .section .rodata
msg:    .ascii "\n*** Hello from PID 1! I am your entire userspace. ***\n\n"
len = . -msg

        .text
        .globl _start
_start:
        mov     $1, %rax
        mov     $1, %rdi
        lea     msg(%rip), %rsi
        mov     $len, %rdx
        syscall
hang:
        mov     $34, %rax
        syscall
        jmp     hang
