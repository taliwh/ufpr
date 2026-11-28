#include <stdio.h>
#include "copiaMaiusculo.h"

#define TAM 9

int main() {
    char texto[] = "abc xyz!";
    char textoMaiusculo[TAM];

    printf("%s\n", texto);
    copiaMaiusculo(texto, textoMaiusculo);
    printf("%s\n", textoMaiusculo);

    return 0;
}
