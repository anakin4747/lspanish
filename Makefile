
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
	$(CC) $(CFLAGS) -o $@ $<

build:
	mkdir build

.PHONY: install
install: build/lspanish
	install -Dm755 build/lspanish $(PREFIX)/bin/lspanish

.PHONY: clean
clean:
	rm -rf build
