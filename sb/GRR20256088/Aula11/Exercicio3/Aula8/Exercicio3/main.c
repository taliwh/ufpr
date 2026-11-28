#include <stdio.h>
#include "intercalaVetores.h"

#define TAM 64

int main() {
    int vet1[TAM], vet2[TAM], vet3[TAM * 2];

    for (int i = 0; i < TAM; i++) {
        vet1[i] = i * 2;
        vet2[i] = i * 2 + 1;
    }

    intercalaVetores(vet1, vet2, vet3, TAM);

    for (int i = 0; i < TAM * 2; i++) {
        printf("%i ", vet3[i]);
    }
    printf("\n");

    return 0;
}
