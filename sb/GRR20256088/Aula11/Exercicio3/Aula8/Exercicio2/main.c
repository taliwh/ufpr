#include <stdio.h>
#include "somaVetores.h"

#define TAM 64

int main() {
    int vet1[TAM], vet2[TAM], vet3[TAM];

    for (int i = 0; i < TAM; i++) {
        vet1[i] = i * 2;
        vet2[i] = i * 2 + 1;
    }

    somaVetores(vet1, vet2, vet3, TAM);

    for (int i = 0; i < TAM; i++) {
        printf("%i ", vet3[i]);
    }
    printf("\n");

    return 0;
}
