# constantes
    .equ caps, 32

.text
.globl paraMaiusculo
.type paraMaiusculo, @function

paraMaiusculo:
    pushq %rbp
    movq %rsp, %rbp

while:
    cmpb $0, (%rdi)
    je fim

    # pega oq ta apontado pelo rdi e move pro reg al
    movb (%rdi), %al

    # se o valor lido eh menor que o ascii do a
    cmpb $'a', %al
    jb fora

    # se o valor lido eh maior que o ascii do z
    cmpb $'z', %al
    ja fora

    subb $caps, %al
    movb %al, (%rdi)

fora:
    incq %rdi
    jmp while

fim:
    movq %rbp, %rsp
    popq %rbp
    ret
