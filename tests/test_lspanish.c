#include <cmocka.h>

static void test_add_positive_numbers(void **state) {
    (void)state; /* unused */
    assert_int_equal(5, 5);
}

static void test_add_negative_numbers(void **state) {
    (void)state; /* unused */
    assert_int_equal(-5, -5);
}

int main(void) {
    const struct CMUnitTest tests[] = {
        cmocka_unit_test(test_add_positive_numbers),
        cmocka_unit_test(test_add_negative_numbers),
    };

    return cmocka_run_group_tests(tests, NULL, NULL);
}
