
ifndef IN_NIX_SHELL
$(error IN_NIX_SHELL is not set, run nix develop first)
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
	-fcf-protection=full

build/lspanish: src/main.c | build
	bear --append -- $(CC) $(CFLAGS) -o $@ $<

build/tests: tests/test_lspanish.c | build
	bear --append -- \
		$(CC) \
			$(CFLAGS) $(shell pkg-config --cflags cmocka) \
			-o $@ $< $(shell pkg-config --libs cmocka)

build:
	mkdir build

.PHONY: install
install: build/lspanish
	install -Dm755 build/lspanish $(PREFIX)/bin/lspanish

.PHONY: clean
clean:
	rm -rf build compile_commands.json

.PHONY: test
test: build/tests
	./build/tests
