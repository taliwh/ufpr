#include <stdio.h>
#include "somaChars.h"

int main() {
    char c1, c2;

    scanf(" %c %c", &c1, &c2);
    printf("%d\n", somaChars(c1, c2));

    return 0;
}
