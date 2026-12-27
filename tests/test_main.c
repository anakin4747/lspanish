
#include "test_lspanish.h"
#include <cmocka.h>

int main(void) {
    const struct CMUnitTest tests[] = {
        cmocka_unit_test(test_add_positive_numbers),
        cmocka_unit_test(test_add_negative_numbers),
    };

    return cmocka_run_group_tests(tests, NULL, NULL);
}
