
#include <hunspell.h>
#include <stdio.h>

#ifndef GIT_COMMIT
#error GIT_COMMIT not defined
#endif

#ifndef GIT_TAG
#error GIT_TAG not defined
#endif

int main() {
    printf("%s\n", GIT_COMMIT);
    printf("%s\n", GIT_TAG);
    return 0;
}
