hostname: { nixpkgs
          , home-manager
          , platform
          , username
          , homeModules
          , systemModules
          , overlays
          , ...
          }:
let
  homeConfiguration = nixpkgs.lib.mkMerge homeModules;
in
nixpkgs.lib.nixosSystem {
  modules = [
    {
      nixpkgs.hostPlatform = nixpkgs.lib.mkDefaut "${platform}";
      nixpkgs.overlays = overlays;
      nix.settings.experimental-features = [ "nix-command" "flakes" ];
    }
    home-manager.nixosModules.home-manager
    {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${username} = homeConfiguration;
      home-manager.extraSpecialArgs = { inherit username; };
    }
  ]
  # Add additional system configuration modules
  ++ systemModules;

  specialArgs = { inherit username; };
}
