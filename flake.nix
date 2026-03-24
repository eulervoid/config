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
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      darwin,
      ...
    }@inputs:
    let
      mkDarwin = import ./lib/mkDarwin.nix;
      mkNixos = import ./lib/mkNixos.nix;
      overlays = [
        # inputs.neovim-nightly-overlay.overlays.default
        # Fix: direnv build failure on darwin due to -linkmode=external with CGO disabled
        # Remove once https://github.com/NixOS/nixpkgs/pull/502769 propagates to nixpkgs-unstable
        (final: prev: {
          direnv = prev.direnv.overrideAttrs (old: {
            postPatch = (old.postPatch or "") + ''
              substituteInPlace GNUmakefile --replace-fail " -linkmode=external" ""
            '';
          });
        })
      ];
      homeModules = [
        ./home.nix
        ./modules/git.nix
        ./modules/nvim.nix
        ./modules/ghostty.nix
        ./modules/zellij.nix
        ./modules/lsp.nix
        ./modules/ssh.nix
      ];
    in
    {
      formatter = {
        x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixpkgs-fmt;
        x86_64-darwin = nixpkgs.legacyPackages.x86_64-darwin.nixpkgs-fmt;
        aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixpkgs-fmt;
      };

      darwinConfigurations.taniyama = mkDarwin "taniyama" {
        inherit
          nixpkgs
          home-manager
          darwin
          overlays
          homeModules
          inputs
          ;
        system = "x86_64-darwin";
        username = "josh";
        systemModules = [ ./darwin/configuration.nix ];
      };

      darwinConfigurations.namioka = mkDarwin "namioka" {
        inherit
          nixpkgs
          home-manager
          darwin
          overlays
          homeModules
          inputs
          ;
        system = "aarch64-darwin";
        username = "eulervoid";
        systemModules = [ ./darwin/configuration.nix ];
      };

      nixosConfigurations.nixos = mkNixos "nixos" {
        inherit
          nixpkgs
          home-manager
          overlays
          inputs
          ;
        system = "x86_64-linux";
        username = "eulervoid";
        homeModules = homeModules ++ [
          ./modules/gnome.nix
          ./modules/chromium.nix
          ./modules/rust.nix
        ];
        systemModules = [
          ./linux/configuration.nix
          ./modules/steam.nix
        ];
      };
    };
}
