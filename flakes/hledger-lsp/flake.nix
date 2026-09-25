{
  description = "LSP for hledger, written in Go";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";

    systems = {
      url = "github:nix-systems/default-darwin";
      flake = false;
    };

    hledger-lsp = {
      url = "github:juev/hledger-lsp";
      flake = false;
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;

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
