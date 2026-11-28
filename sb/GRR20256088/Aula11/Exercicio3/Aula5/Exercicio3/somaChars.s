    .text
    .globl somaChars
    .type somaChars, @function

somaChars:
    pushq %rbp
    movq %rsp, %rbp

    # pega o decimal do ascii
    subb $48, %dil
    subb $48, %sil

    # soma os dois valores e retorna em eax
    addb %dil, %sil
    movsbl %sil, %eax

    movq %rbp, %rsp
    popq %rbp
    ret
