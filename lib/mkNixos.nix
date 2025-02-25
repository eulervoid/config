hostname: { nixpkgs
          , home-manager
          , system
          , username
          , homeModules
          , systemModules
          , overlays
          , inputs
          }:
let
  homeConfiguration = nixpkgs.lib.mkMerge homeModules;
in
nixpkgs.lib.nixosSystem {
  inherit system;

  modules = [
    # Apply our overlays
    { nixpkgs.overlays = overlays; }

    # Setup home-manager with input modules
    home-manager.nixosModules.home-manager
    {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${username} = homeConfiguration;
      home-manager.extraSpecialArgs = { inherit username inputs; };
    }

    # Set minimal configuration
    {
      nix.settings.experimental-features = [ "nix-command" "flakes" ];
    }
  ]
  # Add additional system configuration modules
  ++ systemModules;

  specialArgs = { inherit username inputs; };
}
