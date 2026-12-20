{
  description = "Minimal Brainfuck interpreter and payload toolchain";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        name = "tiny-brainfuck";

        packages = with pkgs; [
          llvmPackages_23.clang
          binutils
          nasm
          gnumake
        ];

        shellHook = ''
          echo "Clang: $(clang --version | head -n1)"
          echo "Linker: $(ld --version | head -n1)"
          echo "NASM: $(nasm --version)"
        '';
      };
    };
}
