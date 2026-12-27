
#include <cmocka.h>
#include <regex.h>
#include <stdcountof.h>
#include <stdio.h>
#include <sys/wait.h>

#include "test_utils.h"

#define VERSION_REGEX "v[0-9]\\.[0-9]\\.[0-9]"
#define HASH_REGEX    "[0-9a-f]{40}"

void test_cli_version_short_flag(void **state) {
    (void)state;

    FILE *fp = popen("./build/lspanish -v", "r");
    assert_non_null(fp);

    char buf[256] = {0};
    size_t count = fread(buf, sizeof(*buf), countof(buf), fp);
    (void)count;
    assert_int_equal(ferror(fp), 0);

    int status = pclose(fp);
    (void)status;

    assert_regex_match(buf,
        "^lspanish "VERSION_REGEX" "HASH_REGEX"$"
    );
}
