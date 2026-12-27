
#include <hunspell.h>
#include <stdio.h>

#ifndef GIT_COMMIT
#error GIT_COMMIT not defined
#endif

int main() {
    printf("%s\n", GIT_COMMIT);
    return 0;
}
