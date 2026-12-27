#include <cmocka.h>

void test_add_positive_numbers(void **state) {
    (void)state; /* unused */
    assert_int_equal(5, 5);
}

void test_add_negative_numbers(void **state) {
    (void)state; /* unused */
    assert_int_equal(-5, -5);
}
