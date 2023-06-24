{
  description = "Home Manager Config (eulervoid)";

  inputs = {
    # Specify the sources of nixpkgs, nix-darwin and home-manager
    nixpkgs.url = "github:nixos/nixpkgs/nixos-23.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-23.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, nixpkgs-unstable, home-manager, darwin, ... }:
    let
      mkDarwin = import ./lib/mkDarwin.nix;
      # mkNixos = import ./lib/mknixos.nix;
      # system = "x86_64-darwin";
      # pkgs = nixpkgs-unstable.legacyPackages.${system};
      overlays = [];
    in {
      # homeConfigurations.josh = home-manager.lib.homeManagerConfiguration {
      #   inherit pkgs;
      #
      #   modules = [ ./home.nix ./modules/git.nix ./modules/nvim.nix ];
      #
      #   # Optionally use extraSpecialArgs
      #   # to pass through arguments to home.nix
      # };

      darwinConfigurations.taniyama = mkDarwin "taniyama" {
        inherit nixpkgs home-manager darwin overlays;
        system = "x86_64-darwin";
        user   = "josh";
      };
    };
}
