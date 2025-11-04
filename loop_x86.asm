section .text
    global _start

_start:
    mov ecx, 10          ; contador para el bucle

loop_start:
    ; Aquí iría el cuerpo del bucle
    ; Por ejemplo, una operación simple como decrementar ecx
    dec ecx              ; decrementa ecx

    cmp ecx, 0           ; compara ecx con 0
    jnz loop_start       ; salta a loop_start si no es cero

    ; Termina el programa
    mov eax, 1           ; sys_exit
    int 0x80             ; interrupción de sistema