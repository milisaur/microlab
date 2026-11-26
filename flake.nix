{
  description = "MicroLab - Personal experimentation laboratory";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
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
            sympy
            scipy
            matplotlib
          ]))

        # C and C++
        gcc
        gnumake
        gdb

        # Engineering tools
        git
        gh
        pkg-config
        hyperfine
        jq

        # Mathematics documentation
        pandoc
      ];

      shellHook = ''
        echo "Welcome to MicroLab."
        echo "Explore. Build. Learn."
      '';
    };
  };
}
