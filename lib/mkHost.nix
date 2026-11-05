# Builds a NixOS or nix-darwin system (picked from `system`) for hosts/<hostname>,
# which must contain configuration.nix and home.nix. `inputOverrides` swaps flake inputs for
# one host (e.g. an older nixpkgs); its modules still see them under the usual names.
{
  inputs,
  overlays ? [ ],
}:
hostname:
{
  system,
  username,
  extraModules ? [ ],
  inputOverrides ? { },
}:
let
  hostInputs = inputs // inputOverrides;
  inherit (hostInputs) nixpkgs home-manager darwin;
  isDarwin = nixpkgs.lib.hasSuffix "darwin" system;
  mkSystem = if isDarwin then darwin.lib.darwinSystem else nixpkgs.lib.nixosSystem;
  homeManagerModule =
    if isDarwin then
      home-manager.darwinModules.home-manager
    else
      home-manager.nixosModules.home-manager;
  hostDir = ../hosts + "/${hostname}";
  specialArgs = {
    inherit username hostname;
    inputs = hostInputs;
  };
in
mkSystem {
  inherit system specialArgs;

  modules = [
    { nixpkgs.overlays = overlays; }
    ../modules/system/common.nix

    homeManagerModule
    {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${username} = import (hostDir + "/home.nix");
      home-manager.extraSpecialArgs = specialArgs;
    }

    (hostDir + "/configuration.nix")
  ]
  ++ extraModules;
}
