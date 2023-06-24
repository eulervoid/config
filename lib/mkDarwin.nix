hostname: { darwin, nixpkgs, home-manager, system, user, overlays }:

darwin.lib.darwinSystem rec {
  inherit system;

  modules = [
    # Apply our overlays 
    { nixpkgs.overlays = overlays; }

    { 
      users.users.${user} = {
        home = "/Users/${user}";
      };
    }

    # ../darwin/configuration.nix 

    home-manager.darwinModules.home-manager {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${user} = import ./home.nix;
    }
  ];
}
