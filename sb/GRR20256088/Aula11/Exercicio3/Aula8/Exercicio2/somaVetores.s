.text
.globl somaVetores
.type somaVetores, @function

somaVetores:
    pushq %rbp
    movq %rsp, %rbp

    cmpl $0, %ecx
    jle fim

somar:
    cmpl $0, %ecx
    je fim

    movl (%rdi), %eax
    addl (%rsi), %eax
    movl %eax, (%rdx)

    addq $4, %rdi # incrementa o ponteiro de 4 em 4 pois eh int
    addq $4, %rsi
    addq $4, %rdx
    decl %ecx
    jmp somar

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
