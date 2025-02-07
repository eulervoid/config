hostname: { darwin
          , nixpkgs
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
darwin.lib.darwinSystem {
  modules = [
    {
      nixpkgs.hostPlatform = nixpkgs.lib.mkDefault "${platform}";
      nixpkgs.overlays = overlays;
      nix.settings.experimental-features = [ "nix-command" "flakes" ];
    }
    home-manager.darwinModules.home-manager
    {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${username} = homeConfiguration;
      home-manager.extraSpecialArgs = { inherit username; };
    }
  ] ++ systemModules;

  specialArgs = { inherit username; };
}
