.text
.globl copiaPositivos
.type copiaPositivos, @function

copiaPositivos:
    pushq %rbp
    movq %rsp, %rbp

    movl $0, %eax # contador de valores positivos

    cmpl $0, %edx
    jle fim

copia:
    cmpl $0, %edx
    je fim

    cmpl $0, (%rdi) # se o valor for negativo, nao coloca ele dentro do vetor
    jl pular

    movl (%rdi), %ecx
    movl %ecx, (%rsi)
    addq $4, %rsi

    incl %eax # contador de valores positivos

pular:
    addq $4, %rdi
    decl %edx
    jmp copia

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
