    .equ FRAME, 16

.section .rodata
printFormat:
    .string "%i\n"

.text
.globl fiboAte
.type fiboAte, @function

fiboAte:
    pushq %rbp
    movq %rsp, %rbp
    subq $FRAME, %rsp

    movl %edi, -4(%rbp) # guarda o valor limite na pilha
    movl $1, -8(%rbp)   # valor atual
    movl $0, -12(%rbp)  # valor anterior

    # se for 0 ou menor, nao ha pq fazer loop, acaba a funcao
    cmpl $0, -4(%rbp)
    jle fim

while:
    # verifica se o valor atual eh maior que o valor digitado
    movl -8(%rbp), %eax
    cmpl -4(%rbp), %eax
    ja fim

    leaq printFormat(%rip), %rdi
    movl %eax, %esi
    movq $0, %rax
    call printf

    # usa um registrador auxiliar (ecx) pra reservar o atual
    movl -8(%rbp), %eax
    movl %eax, %ecx

    # calcula o novo valor atual
    addl -12(%rbp), %eax
    movl %eax, -8(%rbp)

    # atualiza o valor anterior (agr eh 1 valor antes do atual)
    movl %ecx, -12(%rbp)

    jmp while

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
