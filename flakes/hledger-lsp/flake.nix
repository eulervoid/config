{
  description = "LSP for hledger, written in Go";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    hledger-lsp = {
      url = "github:juev/hledger-lsp";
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
        packages.default = pkgs.buildGoLatestModule {
          pname = "hledger-lsp";
          version = "unstable";
          src = inputs.hledger-lsp;
          subPackages = [ "cmd/hledger-lsp" ];
          vendorHash = "sha256-imF6wCMC+5J94TQjZU0SXOwlw5SR/EB60GeYVS3O/iA=";
        };
      };
    };
}
