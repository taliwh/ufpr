#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>

typedef void (*funcao_mensagem)(int); // ponteiro pra receber a funcao da lib

int main(void)
{ 
    void *lib = dlopen("./libmensagem.so", RTLD_NOW);

    if (!lib) {
        fprintf(stderr, "%s\n", dlerror());
        return 1;
    }

    funcao_mensagem imprimir = (funcao_mensagem)dlsym(lib, "imprimir_mensagem"); // recebe a funcao da lib

    if (!imprimir) {
        dlclose(lib);
        return 1;
    }

    int valor;
    scanf("%d", &valor);
    imprimir(valor);

    dlclose(lib); // libera a bilioteca libmensagem.so

    return 0;
}