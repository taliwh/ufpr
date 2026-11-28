#include <stdio.h>
#include "copiaPositivos.h"

#define TAM 64

int main() {
    int vet1[TAM], vet2[TAM];
    int qtd;

    for (int i = 0; i < TAM; i++) {
        scanf("%i", &vet1[i]);
    }

    qtd = copiaPositivos(vet1, vet2, TAM);

    for (int i = 0; i < qtd; i++) {
        printf("%i ", vet2[i]);
    }
    printf("\nquantidade de elementos copiados: %i\n", qtd);

    return 0;
}
