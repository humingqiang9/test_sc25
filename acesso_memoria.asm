section .data
    ; Dados inicializados
    valor1 db 42          ; byte com valor 42
    valor2 dw 1234        ; word (2 bytes) com valor 1234
    valor3 dd 56789       ; dword (4 bytes) com valor 56789
    mensagem db 'Dados armazenados na memoria!', 0

section .bss
    ; Área para dados não inicializados
    buffer resb 10        ; reserva 10 bytes
    temp resw 1           ; reserva 1 word

section .text
    global _start

_start:
    ; Exemplo de armazenamento em memória
    mov al, [valor1]      ; carrega o byte de valor1 em AL
    mov [temp], al        ; armazena AL na posição temp (demonstrando escrita na memória)
    
    ; Armazenando valor diretamente na memória
    mov ebx, 999          ; coloca um valor em EBX
    mov [buffer], ebx     ; armazena EBX nos primeiros 4 bytes de buffer
    
    ; Outros exemplos de acesso à memória
    mov cx, [valor2]      ; carrega word de valor2 em CX
    mov [buffer+4], cx    ; armazena CX nos bytes 4-5 de buffer
    
    ; Finaliza o programa
    mov eax, 1            ; sys_exit
    xor ebx, ebx          ; código de saída 0
    int 0x80