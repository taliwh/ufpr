#include <stdio.h>
#include "itoa.h"

int main() {
    int valor;
    char texto[12];

    scanf("%d", &valor);

    int qtd = itoa(valor, texto);

    printf("string: %s\n", texto);
    printf("quantidade de caracteres: %d\n", qtd);

    return 0;
}
