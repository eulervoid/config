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
    # The cachix branch is the latest commit with prebuilt binaries. Don't let nixpkgs
    # follow ours, that would miss the cache (see modules/system/niri.nix).
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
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
