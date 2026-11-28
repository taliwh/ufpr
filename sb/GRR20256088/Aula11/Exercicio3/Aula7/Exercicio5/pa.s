    .equ FRAME, 16

.section .rodata
printFormat:
    .string "%i "

.text
.globl pa
.type pa, @function

pa:
    pushq %rbp
    movq %rsp, %rbp
    subq $FRAME, %rsp

    movl %edi, -12(%rbp) # primeiro termo da pa (a)
    movl %esi, -8(%rbp)  # razao (r)
    movl %edx, -4(%rbp)  # quantidade de elementos (n)
    movl $1, -16(%rbp)   # iterador do loop

while:
    # se o iterador for maior que n (-4(%rbp)), pula pra fora do loop
    movl -16(%rbp), %ecx
    cmpl -4(%rbp), %ecx
    jg fim

    leaq printFormat(%rip), %rdi
    movl -12(%rbp), %esi
    movq $0, %rax
    call printf

    incl -16(%rbp)

    # atualizando o termo atual
    movl -8(%rbp), %eax
    addl %eax, -12(%rbp)
    jmp while

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
