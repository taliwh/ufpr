    .text
    .type fat, @function
    .globl fat

fat:
    pushq %rbp
    movq %rsp, %rbp

    movl $1, %eax # acumulador comeca em 1

loop:
    cmpl $1, %edi
    jle fim

    mull %edi # eax = eax * edi
    decl %edi # edi = edi - 1

    jmp loop

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
