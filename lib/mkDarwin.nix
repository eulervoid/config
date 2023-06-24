hostname: { 
  darwin, 
  nixpkgs, 
  home-manager, 
  system, 
  user, 
  homeModules,
  systemModules,
  overlays 
}:
let 
  homeConfiguration = nixpkgs.lib.mkMerge homeModules;
in
darwin.lib.darwinSystem rec {
  inherit system;

  modules = [
    # Apply overlays 
    { nixpkgs.overlays = overlays; }

    # Setup home-manager
    home-manager.darwinModules.home-manager {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${user} = homeConfiguration;
    }
     
    # Set minimal configuration
    { 
      services.nix-daemon.enable = true;
      nix.settings.experimental-features = [ "nix-command" "flakes" ];
      programs.zsh.enable = true;      
      users.users.${user} = {
        name = "${user}";
        home = "/Users/${user}";
      };
    }
  ] 
  # Add additional system configuration modules
  ++ systemModules;
}
