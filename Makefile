
ifeq ($(IN_NIX_SHELL)$(NIX_BUILD_TOP),)
RED := $(shell printf '\033[31m')
GREEN := $(shell printf '\033[32m')
RESET := $(shell printf '\033[0m')
$(warning $(RED)BUILD IS NOT USING NIX, BUILD MAY FAIL$(RESET))
$(warning $(RED)YOU MUST SORT OUT DEPENDENCIES YOURSELF IF NOT USING NIX$(RESET))
$(warning $(GREEN)JUST CHOOOSE NIX: run nix develop then make$(RESET))
endif

PREFIX ?= /usr/local
CC ?= gcc
CFLAGS ?= \
	-O2 \
	-Wall \
	-Wconversion \
	-Wextra \
	-Wformat=2 \
	-Wnull-dereference \
	-Wpedantic \
	-Wshadow \
	-Wsign-conversion \
	-Wstrict-prototypes \
	-Wundef \
	-fcf-protection=full \
	-MMD -MP -MF $@.d \
	-Isrc -Itests \
	-DGIT_COMMIT=\"$(shell git rev-parse HEAD)\" \
	-DGIT_TAG=\"$(shell git tag)\" \
	$(shell pkg-config --cflags --libs hunspell)

build/lspanish: src/main.c | build
	bear --append -- $(CC) $(CFLAGS) -o $@ $<

build/tests: tests/test_main.c build/lspanish
	bear --append -- \
		$(CC) \
			$(CFLAGS) -Itests $(shell pkg-config --cflags cmocka) \
			-o $@ $< $(shell pkg-config --libs cmocka)

build:
	mkdir build

.PHONY: install
install: build/lspanish
	install -Dm755 build/lspanish $(PREFIX)/bin/lspanish

.PHONY: uninstall
uninstall:
	 rm $(PREFIX)/bin/lspanish

.PHONY: clean
clean:
	rm -rf build compile_commands.json result

.PHONY: test tests
test tests: build/tests
	./build/tests

.PHONY: all-tests
all-tests: test
	valgrind \
		--leak-check=full \
		--show-leak-kinds=all \
		--track-origins=yes \
		--error-exitcode=1 \
		build/lspanish

-include $(wildcard build/*.d)
