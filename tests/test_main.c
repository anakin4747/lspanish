
#include "test_jsonrpc.h"
#include <cmocka.h>

int main(void) {
    const struct CMUnitTest tests[] = {
        cmocka_unit_test(test_jsonrpc_parses_successfully),
    };

    return cmocka_run_group_tests(tests, NULL, NULL);
}
