
# Spanish Language Server - lspanish

Writing a language server to learn Spanish.

## resources

I got Spanish 101 and 102 from
https://opensource.com/article/20/2/open-education-spanish

## installation

### with nix

install from GitHub:

```sh
nix profile add github:anakin4747/lspanish
```

or install from source:

```sh
git clone https://github.com/anakin4747/lspanish
nix profile add ./lspanish
```

uninstall:

```sh
nix profile remove lspanish
```

### without nix

install from source:

```sh
git clone https://github.com/anakin4747/lspanish
make -C lspanish install
```

uninstall:

```sh
make -C lspanish uninstall
```
