{
  description = "MicroLab development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
  in {
    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        # Java
        jdk25
        maven

        # Rust
        rustc
        cargo
        rustfmt
        clippy
        rust-analyzer

        # Python and mathematics
        (python3.withPackages (ps:
          with ps; [
            numpy
            matplotlib
            sympy
          ]))

        # C and systems programming
        gcc
        gnumake
        gdb

        # Development tools
        git
        gh
        pkg-config
        hyperfine
      ];

      shellHook = ''
        echo "MicroLab development environment"
      '';
    };
  };
}
