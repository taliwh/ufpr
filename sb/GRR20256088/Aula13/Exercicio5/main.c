#include <stdio.h>

int itoa(int n, char *c);

int main() {
    int valor;
    char string[12];

    scanf("%d", &valor);

    int qtd = itoa(valor, string);

    printf("string: %s\n", string);
    printf("quantidade de caracteres: %d\n", qtd);

    return 0;
}