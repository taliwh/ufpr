
.equ BRK, 12
.equ ALINHAMENTO, 16

.section .text

.globl valorBRK
.globl alocarMemoria

valorBRK:
    # pega o valor atual do brk
    movq $BRK, %rax
    movq $0, %rdi
    syscall
    ret


alocarMemoria:
    pushq %rbp
    movq %rsp, %rbp

    # alinha a quantidade de bytes para multiplo de 16
    addq $15, %rdi
    andq $-16, %rdi
    movq %rdi, %r8

    # pega o endereco atual do brk
    movq $BRK, %rax
    movq $0, %rdi
    syscall
    movq %rax, %r9 # guarda o endereco antigo

    # calcula o novo endereco do brk
    movq %r9, %rdi
    addq %r8, %rdi

    # syscall para mover o brk
    movq $BRK, %rax
    syscall

    # verifica se conseguiu mover o brk
    cmpq %rdi, %rax
    jne erro

    # retorna o endereco antigo do brk
    movq %r9, %rax
    jmp fim

erro:
    movq $0, %rax

fim:
    popq %rbp
    ret

