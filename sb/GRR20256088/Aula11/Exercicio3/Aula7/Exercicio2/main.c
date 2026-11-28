#include <stdio.h>
#include "paraMaiusculo.h"

int main() {
    char str[16];

    scanf("%15s", str);
    paraMaiusculo(str);
    printf("%s\n", str);

    return 0;
}
