{
  description = "eulervoid systems config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hledger-lsp = {
      url = "path:flakes/hledger-lsp";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    # 26.05 pins for taniyama: nixpkgs 26.11 dropped x86_64-darwin
    nixpkgs-2605.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
    darwin-2605 = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs-2605";
    };
    home-manager-2605 = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs-2605";
    };
    hledger-lsp-2605 = {
      url = "path:flakes/hledger-lsp";
      inputs.nixpkgs.follows = "nixpkgs-2605";
    };
  };

  outputs =
    inputs:
    let
      mkHost = import ./lib/mkHost.nix { inherit inputs; };
    in
    {
      darwinConfigurations = {
        namioka = mkHost "namioka" {
          system = "aarch64-darwin";
          username = "eulervoid";
        };
        taniyama = mkHost "taniyama" {
          system = "x86_64-darwin";
          username = "josh";
          inputOverrides = {
            nixpkgs = inputs.nixpkgs-2605;
            darwin = inputs.darwin-2605;
            home-manager = inputs.home-manager-2605;
            hledger-lsp = inputs.hledger-lsp-2605;
          };
        };
      };

      nixosConfigurations = {
        nixos = mkHost "nixos" {
          system = "x86_64-linux";
          username = "eulervoid";
        };
        minis = mkHost "minis" {
          system = "x86_64-linux";
          username = "eulervoid";
        };
      };
    };
}
