#include <stdio.h>
#include "dividir.h"

int main() {
    int resto;

    int resultado = dividir(-5, 2, &resto);

    printf("%d\n", resultado);
    printf("%d\n", resto);

    return 0;
}
