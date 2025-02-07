{
  description = "eulervoid systems config";

  inputs = {
    # Specify the sources of nixpkgs, nix-darwin and home-manager
    nixpkgs.url = "github:NixOS/nixpkgs?rev=d2faa1bbca1b1e4962ce7373c5b0879e5b12cef2";
    darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, darwin, ... }:
    let
      mkDarwin = import ./lib/mkDarwin.nix;
      mkNixos = import ./lib/mkNixos.nix;
      overlays = [ ];
      homeModules = [
        ./home.nix
        ./modules/git.nix
        ./modules/nvim.nix
        ./modules/alacritty.nix
      ];
    in
    {
      formatter = {
        x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixpkgs-fmt;
        x86_64-darwin = nixpkgs.legacyPackages.x86_64-darwin.nixpkgs-fmt;
        aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixpkgs-fmt;
      };

      darwinConfigurations.taniyama = mkDarwin "taniyama" {
        inherit nixpkgs home-manager darwin overlays homeModules;
        platform = "x86_64-darwin";
        username = "josh";
        systemModules = [ ./darwin/configuration.nix ];
      };

      darwinConfigurations.namioka = mkDarwin "namioka" {
        inherit nixpkgs home-manager darwin overlays homeModules;
        platform = "aarch64-darwin";
        username = "eulervoid";
        systemModules = [ ./darwin/configuration.nix ];
      };

      nixosConfigurations.nixos = mkNixos "nixos" {
        inherit nixpkgs home-manager overlays;
        platform = "x86_64-linux";
        username = "eulervoid";
        homeModules = homeModules ++ [ 
          ./modules/gnome.nix 
          ./modules/chromium.nix 
          ./modules/rust.nix
        ];
        systemModules = [ ./linux/configuration.nix ];
      };
    };
}
