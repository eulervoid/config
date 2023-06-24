hostname: { 
  darwin, 
  nixpkgs, 
  home-manager, 
  system, 
  username, 
  homeModules,
  systemModules,
  overlays 
}:
let 
  homeConfiguration = nixpkgs.lib.mkMerge homeModules;
in
darwin.lib.darwinSystem {
  inherit system;

  modules = [
    # Apply overlays 
    { nixpkgs.overlays = overlays; }

    # Setup home-manager with input modules
    home-manager.darwinModules.home-manager {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${username} = homeConfiguration;
    }
     
    # Set minimal configuration
    { 
      services.nix-daemon.enable = true;
      nix.settings.experimental-features = [ "nix-command" "flakes" ];
      programs.zsh.enable = true;      
      users.users.${username} = {
        name = "${username}";
        home = "/Users/${username}";
      };
    }
  ] 
  # Add additional system configuration modules
  ++ systemModules;

  specialArgs = { inherit username; };
}
