{
  description = "Development environment for lesson 1 - cross-compilation";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      bootlinToolchain = pkgs.fetchzip {
        url = "https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64/tarballs/aarch64--glibc--stable-2024.05-1.tar.xz";
        hash = "sha256-CyNljDQDI26O0ukyA1Wu/3bRXLw45Qt00FNVe4m4G8g=";
      };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.gnumake
          pkgs.gcc
        ];

        shellHook = ''
          export PATH="${bootlinToolchain}/bin:$PATH"
        '';
      };
    };
}
