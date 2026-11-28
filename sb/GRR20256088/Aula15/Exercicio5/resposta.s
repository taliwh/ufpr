.equ FRAME, 16

.equ a, -12
.equ r, -8
.equ n, -4
.equ buffer, -32

.equ READ, 0
.equ STDIN, 0
.equ WRITE, 1
.equ STDOUT, 1
.equ EXIT, 60

.text
.globl main
.type main, @function

main:
    pushq %rbp
    movq %rsp, %rbp
    subq $FRAME, %rsp

    call readInt
    movl %eax, a(%rbp)

    call readInt
    movl %eax, r(%rbp)

    call readInt
    movl %eax, n(%rbp)

    movl a(%rbp), %ebx # primeiro termo da pa
    movl $1, %ecx # iterador do loop

while:
    # se a quantidade de vezes do loop for maior que N (-4(%rbp)), pula pra fora do loop
    cmpl n(%rbp), %ecx
    ja fim

    movl %ecx, -16(%rbp) # salva o iterador pois a chamada pode alterar ele

    movl %ebx, %edi
    call writeInt

    movl -16(%rbp), %ecx
    incl %ecx

    # atualizando o termo atual
    addl r(%rbp), %ebx
    jmp while

fim:
    # syscall exit
    movq $EXIT, %rax
    movq $0, %rdi
    syscall

# le um inteiro usando read e converte com atoi
readInt:
    pushq %rbp
    movq %rsp, %rbp
    subq $32, %rsp

    # indice do buffer
    xorl %r8d, %r8d

skipSpaces:
    # syscall read
    movq $READ, %rax
    movq $STDIN, %rdi
    leaq buffer(%rbp), %rsi
    movq $1, %rdx
    syscall

    cmpq $1, %rax
    jne endRead

    movb buffer(%rbp), %cl

    # se o caractere for um espaco, continua lendo
    cmpb $' ', %cl
    je skipSpaces
    cmpb $'\n', %cl
    je skipSpaces
    cmpb $'\t', %cl
    je skipSpaces
    cmpb $'\r', %cl
    je skipSpaces

    # ja leu o primeiro caractere do numero
    movq $1, %r8

readChars:
    # verifica se o buffer ainda tem espaco
    cmpq $31, %r8
    jae endRead

    movq $READ, %rax
    movq $STDIN, %rdi
    leaq buffer(%rbp, %r8, 1), %rsi
    movq $1, %rdx
    syscall

    cmpq $1, %rax
    jne endRead

    movb buffer(%rbp, %r8, 1), %cl

    # se encontrar um separador, terminou de ler o numero
    cmpb $' ', %cl
    je endRead
    cmpb $'\n', %cl
    je endRead
    cmpb $'\t', %cl
    je endRead
    cmpb $'\r', %cl
    je endRead

    incq %r8
    jmp readChars

endRead:
    # coloca o terminador no final da string
    movb $0, buffer(%rbp, %r8, 1)

    # chama atoi para converter a string em inteiro
    leaq buffer(%rbp), %rdi
    call atoi

    movq %rbp, %rsp
    popq %rbp
    ret


# recebe um inteiro em edi, converte com itoa e escreve com write
writeInt:
    pushq %rbp
    movq %rsp, %rbp
    subq $32, %rsp

    # chama itoa para converter o inteiro em string
    leaq buffer(%rbp), %rsi
    call itoa

    # pega a quantidade de caracteres retornada pelo itoa
    movslq %eax, %rdx

    # adiciona um espaco no final, igual ao printf("%i ")
    movb $' ', buffer(%rbp, %rdx, 1)
    incq %rdx

    movq $WRITE, %rax
    movq $STDOUT, %rdi
    leaq buffer(%rbp), %rsi
    syscall

    movq %rbp, %rsp
    popq %rbp
    ret

