# constantes
    .equ STDOUT, 1
# posicoes na stack
    .equ ptrOla, -8 # local do ponteiro para str_ola na pilha
    .equ localSize, -16

    .section .rodata
STR_OLA:
    .string "Ola\n"
    .text
    .globl main
    .type main, @function
main:
    pushq %rbp 
    movq %rsp, %rbp
    addq $localSize, %rsp # final do prologo
    leaq STR_OLA(%rip), %rsi # carregar o end. base de str_ola para rsi usando rip
    movq %rsi, ptrOla(%rbp) # armazenar o endereco de str_ola na pilha
while:
    movq ptrOla(%rbp), %rsi # carregar a posicao atual para rsi
    cmpb $0, (%rsi) # o valor na posicao de memoria eh \0?
    je fimLoop # salta se igual. checa flag z em rflags

    movl $1, %edx # imprimir 1 caractere
    movq $STDOUT, %rdi # id. arquivo stdout em rdi
    call write # chama funcao do c

    addq $1, ptrOla(%rbp) # somar um no endereco armazenado na pilha
    jmp while # salto incondicional

fimLoop: # label de saida
    movl $0, %eax # return 0
    movq %rbp, %rsp
    popq %rbp # fim do epilogo
    ret # retornar ao chamador
