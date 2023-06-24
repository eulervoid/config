hostname: { nixpkgs, home-manager, system, user, overlays }:

nixpkgs.lib.nixosSystem rec {
  inherit system;

  modules = [
    # Apply our overlays
    { nixpkgs.overlays = overlays; }

    # ../nixos/hardware/${hostname}.nix
    ../nixos/configuration.nix
    
    home-manager.nixosModules.home-manager {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${user} = import ./home.nix;
    }

    # expose some extra arguments for modules
    {
      config._module.args = {
        currentHostname = hostname;
        currentSystem = system;
      };
    }
  ];
}
