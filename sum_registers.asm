; x86汇编程序 - 使用寄存器计算两数之和
section .data
    num1 dd 15          ; 定义第一个数
    num2 dd 25          ; 定义第二个数

section .bss
    result resd 1       ; 为结果预留空间

section .text
    global _start

_start:
    ; 将num1加载到eax寄存器
    mov eax, [num1]
    
    ; 将num2加载到ebx寄存器
    mov ebx, [num2]
    
    ; 计算eax + ebx，结果存储在eax中
    add eax, ebx
    
    ; 将结果保存到内存中的result变量
    mov [result], eax
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核