#include <stdio.h>
#include "fat.h"

int main() {
    int n;

    scanf("%d", &n);

    n = fat(n);

    printf("%d\n", n);

    return 0;
}
