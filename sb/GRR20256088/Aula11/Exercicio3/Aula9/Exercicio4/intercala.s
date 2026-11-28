.text
.globl intercala
.type intercala, @function

intercala:
    pushq %rbp
    movq %rsp, %rbp

    cmpl $0, %ecx
    jle fim

loop:
    cmpl $0, %ecx
    je fim

    movl (%rdi), %eax
    movl %eax, (%rdx)

    movl (%rsi), %eax
    movl %eax, 4(%rdx)

    addq $4, %rdi
    addq $4, %rsi
    addq $8, %rdx
    decl %ecx

    jmp loop

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
