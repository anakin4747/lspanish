{
  description = "Language Server for Spanish";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        pname = "lspanish";
        version = "0.1.0";
        src = ./.;

        nativeBuildInputs = with pkgs; [
          gnumake
          bear
          pkg-config
        ];

        buildInputs = with pkgs; [
            hunspell
        ];

        doCheck = true;
        checkTarget = "all-tests";
        nativeCheckInputs = with pkgs; [
          cmocka
          valgrind
        ];

        makeFlags = [ "PREFIX=$(out)" ];
      };

      devShells.${system}.default = pkgs.mkShell {
        inputsFrom = [ self.packages.${system}.default ];

        packages = with pkgs; [
          clang-tools
          gdb
        ];
      };
    };
}
