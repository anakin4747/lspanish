
#include <regex.h>
#include <stdio.h>
#include <cmocka.h>

static void assert_regex_match(const char *str, const char *pattern) {
    regex_t regex;
    int err = regcomp(&regex, pattern, REG_EXTENDED | REG_NOSUB);
    if (err != 0) {
        char errbuf[128];
        regerror(err, &regex, errbuf, sizeof(errbuf));
        fail_msg("Invalid regex '%s': %s", pattern, errbuf);
    }

    int match = regexec(&regex, str, 0, NULL, 0);
    regfree(&regex);

    if (match != 0) {
        fail_msg("String \"%s\" did not match regex \"%s\"", str, pattern);
    }
}
