section .data
    byte_value db 0x2A              ;created variables
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    first_number dq 125
    second_number dq 8
    signed_number dq -37
    MULTIPLIER equ 3
section .bss            ;Reserved variables for storing values
    copy_byte resq 1
    copy_word resq 1
    copy_dword resq 1
    copy_qword resq 1
    copy_first resq 1
    copy_second resq 1
    
    result_add resq 1   ;reserved variables for storing responses
    result_sub resq 1
    result_imul resq 1
    div_quot resq 1
    div_rem resq 1
    result_signed resq 1
section .text
global main
main:
    mov rbp, rsp; for correct debugging
    movzx rax, byte [byte_value]   ;copied a number from a variable into the registres
    movzx rbx, word [word_value]
    mov ecx, [dword_value]
    mov rdx, [qword_value]          
    mov rsi, [first_number]        
    mov rdi, [second_number]
    
    mov [copy_byte], rax    ;saved a value from the registers into a variable in memory
    mov [copy_word], rbx
    mov [copy_dword], rcx
    mov [copy_qword], rdx
    mov [copy_first], rsi
    mov [copy_second], rdi
    
    mov rax, [first_number]  ;rax = first number
    add rax, [second_number] ;rax = first num + second num
    mov [result_add], rax  ;saved the response from the registers into a variable
    
    mov rax, [first_number] ;rax = first number
    sub rax, [second_number] ;rax = first num - second num
    mov [result_sub], rax ;saved the response from the registers into a variable
    
    mov rax, [first_number] ;rax = first number
    imul rax, [second_number] ;rax = first num * second num
    mov [result_imul], rax ;saved the response from the registers into a variable
    
    xor rdx, rdx  ;cleared rdx so that the division result would be accurate and not cause any confusion
    mov rax, [first_number] ;dividend in rax
    mov rbx, [second_number] ;divider in rbx
    div rbx  ;divide 125 by 8. RAX will be 15, in RDX will be 5
    
    mov [div_quot], rax ;rax = 15
    mov [div_rem], rdx ;rdx = 5
    
    mov rax, [signed_number] ;rax = signed number
    add rax, [second_number] ;rax = signed number + second number
    mov [result_signed], rax ; save result in result_signed
    
    xor rax, rax
    ret
