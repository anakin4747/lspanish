
#include "test_jsonrpc.h"
#include "test_cli.h"
#include <cmocka.h>

int main(void) {
    const struct CMUnitTest tests[] = {
        cmocka_unit_test(test_cli_version_short_flag),
    };

    return cmocka_run_group_tests(tests, NULL, NULL);
}
