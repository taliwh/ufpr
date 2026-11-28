.equ TAM, 9

.section .rodata
texto:
    .string "abc xyz!"

formato:
    .string "%s\n"


.section .bss
textoMaiusculo:
    .skip TAM


.text
.globl main
.type main, @function

main:
    pushq %rbp
    movq %rsp, %rbp

    # imprime a string original
    leaq formato(%rip), %rdi
    leaq texto(%rip), %rsi
    movq $0, %rax
    call printf

    # tenta modificar um caractere da string original p item b
    # movb $'X', texto(%rip)

    # copia a string para o vetor em bss
    leaq texto(%rip), %rsi
    leaq textoMaiusculo(%rip), %rdi

while:
    movb (%rsi), %al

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
    movb %al, (%rdi)

    incq %rsi
    incq %rdi
    jmp while

fim:
    # coloca o terminador no final da string
    movb $0, (%rdi)

    # imprime a string em maiusculo
    leaq formato(%rip), %rdi
    leaq textoMaiusculo(%rip), %rsi
    movq $0, %rax
    call printf

    movl $0, %eax
    movq %rbp, %rsp
    popq %rbp
    ret
