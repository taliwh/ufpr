#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <stdint.h>

void* alocarMemoria(intptr_t bytes);
void* valorBRK();

int main(void) {
    char c[2];

    printf("printf inicializa a libc\n");

    printf("BRK Atual: %p\n", valorBRK());

    void* ptr1 = alocarMemoria(1);
    printf("PTR1: %p\n", ptr1);
    read(STDIN_FILENO, c, 2);

    ((char*)ptr1)[0] = 'a';
    read(STDIN_FILENO, c, 2);

    void* ptr2 = alocarMemoria(16);
    printf("PTR2: %p\n", ptr2);
    ((char*)ptr2)[0] = 'b';
    read(STDIN_FILENO, c, 2);

    void* ptr3 = alocarMemoria(4096);
    printf("PTR3: %p\n", ptr3);
    ((char*)ptr3)[4095] = 'c';
    read(STDIN_FILENO, c, 2);

    void* ptr4 = alocarMemoria(4096);
    printf("PTR4: %p\n", ptr4);
    ((char*)ptr4)[4095] = 'd';
    read(STDIN_FILENO, c, 2);

    printf("BRK Atual: %p\n", valorBRK());

    return 0;
}