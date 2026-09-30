{
  description = "Lini: one small language for every figure, compiled to SVG";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    lini = {
      url = "github:monfa-red/lini";
      flake = false;
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      perSystem = { pkgs, ... }: {
        packages.default = pkgs.rustPlatform.buildRustPackage {
          pname = "lini";
          version = "unstable";
          src = inputs.lini;
          cargoLock.lockFile = "${inputs.lini}/Cargo.lock";
          cargoBuildFlags = [ "--package" "lini" ];
          doCheck = false;
          meta.mainProgram = "lini";
        };
      };
    };
}
