.text
.type binario, @function
.globl binario

binario:
    pushq %rbp
    movq %rsp, %rbp
    subq $16, %rsp

    # verifica se o numero eh negativo
    cmpl $0, %edi
    jge positivo

    # encontra a quantidade de bits necessaria
    movl $1, -4(%rbp)

largura:
    movl $1, %eax
    movl -4(%rbp), %ecx
    decl %ecx
    shll %cl, %eax
    negl %eax

    # verifica se o numero cabe nessa quantidade de bits
    cmpl %eax, %edi
    jge converte

    incl -4(%rbp)
    jmp largura

converte:
    # calcula 2 elevado a quantidade de bits + valor
    movl $1, %eax
    movl -4(%rbp), %ecx
    shll %cl, %eax
    addl %edi, %eax

    # chama a funcao novamente com o valor em complemento de 2
    movl %eax, %edi
    call binario
    jmp fim

positivo:
    movl %edi, %eax
    cmpl $0, %edi
    je fim

    movl $2, %ebx
    movq $0, %rdx
    divl %ebx

    movl %edx, -4(%rbp) # guardo o val % 2
    movl $10, -8(%rbp)
    movl %eax, %edi
    call binario
    mull -8(%rbp) # 10 * binario(val/2)
    addl -4(%rbp), %eax

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
    