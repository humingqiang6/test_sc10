; x86汇编程序 - 使用寄存器计算多个数的和
section .data
    numbers dd 10, 20, 30, 40, 50    ; 定义数组包含5个数字

section .bss
    sum resd 1                       ; 存储总和

section .text
    global _start

_start:
    mov ecx, 5          ; 循环计数器，表示数组元素个数
    mov esi, 0          ; 数组索引
    xor eax, eax        ; 清零eax寄存器，用于存储累加结果

calculate_sum:
    add eax, [numbers + esi*4]  ; 将数组元素加到eax中
    inc esi                     ; 增加索引
    loop calculate_sum          ; 循环直到ecx为0

    ; 将结果保存到内存
    mov [sum], eax

    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核