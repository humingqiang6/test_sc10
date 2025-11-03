section .data
    hello db 'Hello', 0xA  ; 'Hello' followed by newline
    hello_len equ $ - hello ; length of the hello string

section .text
    global _start

_start:
    ; write system call
    mov eax, 4          ; sys_write system call number
    mov ebx, 1          ; file descriptor (stdout)
    mov ecx, hello      ; message to write
    mov edx, hello_len  ; number of bytes to write
    int 0x80            ; call kernel

    ; exit system call
    mov eax, 1          ; sys_exit system call number
    mov ebx, 0          ; exit status
    int 0x80            ; call kernel