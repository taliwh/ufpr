.section .rodata
printFormat:
    .string "%i %c\n"

.text
.globl tabelaAscii
.type tabelaAscii, @function

tabelaAscii:
    pushq %rbp
    movq %rsp, %rbp
    subq $16, %rsp

    cmpl $0, %esi
    jle fim

    movq %rdi, -8(%rbp)  # inicio do vetor
    movslq %esi, %rax
    addq %rdi, %rax
    movq %rax, -16(%rbp) # final do vetor

    movq %rdi, %rcx
    movl %esi, %eax

loop_ascii:
    movl %esi, %edx
    subl %eax, %edx # edx vale 0, dps 1, dps 2, dps 3, ...
    movb %dl, (%rcx)
    incq %rcx
    subl $1, %eax
    jnz loop_ascii # loop (se eax n for zero)

loop_impressao:
    movq -8(%rbp), %rcx
    cmpq -16(%rbp), %rcx
    je fim

    leaq printFormat(%rip), %rdi # endereco da string em rdi
    movsbl (%rcx), %esi
    movsbl (%rcx), %edx
    movq $0, %rax # sem ponto flutuante
    call printf

    addq $1, -8(%rbp)
    jmp loop_impressao

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
