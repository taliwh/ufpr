# constantes
    .equ STDIN, 0
    .equ STDOUT, 1

# posicoes na stack
    .equ vetor, -16
    .equ local_size, 16

    .text
    .globl echo
    .type echo, @function

echo:
    pushq %rbp
    movq %rsp, %rbp
    subq $local_size, %rsp

    # le um caractere e o enter do teclado
    movl $STDIN, %edi
    leaq vetor(%rbp), %rsi
    movl $2, %edx
    call read

    # escreve o caractere lido na tela
    movl $STDOUT, %edi
    leaq vetor(%rbp), %rsi
    movl $2, %edx
    call write

    movq %rbp, %rsp
    popq %rbp
    ret
