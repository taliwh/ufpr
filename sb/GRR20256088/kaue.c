#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <stdlib.h>

void* valorBRK();

void* alocarMemoria(intptr_t bytes) {
    void* brk = valorBRK(); 
    if (bytes % 16 == 0)
        sbrk(bytes); // isso aq funciona tipo a stack, soq pra cima ok lindo maravilhoso deus mestre 
    else
        sbrk(bytes - bytes % 16 + 16);
    return brk;
}

void* valorBRK() {
    return sbrk(0); // ponteiro inicial do brk
}

int main() {
    char c[2]; entendi pq esses 2 bytes alocam 16 bytes ja
    printf("Mantenha esse printf aqui. Prints e afins inicializam a libc, o que "
    "pode alocar espaço internamente na heap\n");
    printf("BRK Atual: %ld\n", valorBRK());
    void* ptr1 = alocarMemoria(1);
    printf("PTR1: %ld\n", ptr1);
    // usar read para pausar para garantir que scanf e afins não fazem malloc
    read(STDIN_FILENO, c, 2); // char + \n
    void* ptr2 = alocarMemoria(16); 

    
    printf("PTR2: %ld\n", ptr2);
    read(STDIN_FILENO, c, 2);
    void* ptr3 = alocarMemoria(4096);

    printf("PTR3: %ld\n", ptr3);
    read(STDIN_FILENO, c, 2);
    void* ptr4 = alocarMemoria(4096);
    printf("PTR4: %ld\n", ptr4);
    read(STDIN_FILENO, c, 2);
    printf("BRK Atual: %ld\n", valorBRK());
    return 0;
}