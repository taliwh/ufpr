# constantes
    .equ STDOUT, 1

# posicoes na stack
    .equ ptrStr, -8 # local do ponteiro na pilha
    .equ localSize, -16

    .text
    .globl imprimeStr
    .type imprimeStr, @function

imprimeStr:
    pushq %rbp
    movq %rsp, %rbp
    addq $localSize, %rsp # final do prologo

    movq %rdi, ptrStr(%rbp) # armazenar o endereco da string na pilha

while:
    movq ptrStr(%rbp), %rsi # carregar a posicao atual para rsi
    cmpb $0, (%rsi) # o valor na posicao de memoria eh \0?
    je fimLoop # salta se igual

    movl $1, %edx # imprimir 1 caractere
    movq $STDOUT, %rdi # id arquivo stdout em rdi
    call write # chama funcao do c

    addq $1, ptrStr(%rbp) # somar um no endereco armazenado na pilha
    jmp while # salto incondicional

fimLoop:
    movq %rbp, %rsp
    popq %rbp # fim do epilogo
    ret # retornar ao chamador
