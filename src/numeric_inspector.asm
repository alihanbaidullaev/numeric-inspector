section .data
    byte_value db 0x2A              
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    first_number dq 125
    second_number dq 8
    signed_number dq -37
    MULTIPLIER equ 3
section .bss            
    copy_byte resq 1
    copy_word resq 1
    copy_dword resq 1
    copy_qword resq 1
    copy_first resq 1
    copy_second resq 1
    
    result_add resq 1   
    result_sub resq 1
    result_imul resq 1
    div_quot resq 1
    div_rem resq 1
    result_signed resq 1
section .text
global main
main:
    mov rbp, rsp; for correct debugging
    movzx rax, byte [byte_value]   
    movzx rbx, word [word_value]
    mov ecx, [dword_value]
    mov rdx, [qword_value]          
    mov rsi, [first_number]        
    mov rdi, [second_number]
    
    mov [copy_byte], rax   
    mov [copy_word], rbx
    mov [copy_dword], rcx
    mov [copy_qword], rdx
    mov [copy_first], rsi
    mov [copy_second], rdi
    
    mov rax, [first_number]  
    add rax, [second_number] 
    mov [result_add], rax  
    
    mov rax, [first_number] 
    sub rax, [second_number] 
    mov [result_sub], rax 
    
    mov rax, [first_number] 
    imul rax, [second_number] 
    mov [result_imul], rax 
    
    xor rdx, rdx
    mov rax, [first_number]
    mov rbx, [second_number] 
    div rbx  
    
    mov [div_quot], rax 
    mov [div_rem], rdx 
    
    mov rax, [signed_number] 
    add rax, [second_number]
    mov [result_signed], rax
    
    xor rax, rax
    ret
