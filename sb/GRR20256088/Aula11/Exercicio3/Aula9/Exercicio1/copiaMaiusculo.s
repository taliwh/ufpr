.text
.globl copiaMaiusculo
.type copiaMaiusculo, @function

copiaMaiusculo:
    pushq %rbp
    movq %rsp, %rbp

while:
    movb (%rdi), %al

    # verifica se chegou ao final da string
    cmpb $0, %al
    je fim

    # verifica se o caractere esta entre a e z
    cmpb $'a', %al
    jb copia

    cmpb $'z', %al
    ja copia

    # transforma a letra em maiuscula
    subb $32, %al

copia:
    movb %al, (%rsi)

    incq %rdi
    incq %rsi
    jmp while

fim:
    # coloca o terminador no final da string
    movb $0, (%rsi)

    movq %rbp, %rsp
    popq %rbp
    ret
