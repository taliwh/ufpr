.text
.globl intercalaVetores
.type intercalaVetores, @function

intercalaVetores:
    pushq %rbp
    movq %rsp, %rbp

    cmpl $0, %ecx
    jle fim

intercala:
    cmpl $0, %ecx
    je fim

    # pega oq ta no vetor 1 e poe nos indices pares do vetor 3
    movl (%rdi), %eax
    movl %eax, (%rdx)

    # pega oq ta no vetor 2 e poe nos indices impares do vetor 3
    movl (%rsi), %eax
    movl %eax, 4(%rdx)

    addq $4, %rdi
    addq $4, %rsi
    addq $8, %rdx
    decl %ecx

    jmp intercala

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
