{ ... }:
{
  imports = [
    ../../home
    ../../modules/home/gnome.nix
    ../../modules/home/niri.nix
    ../../modules/home/desktop.nix
    ../../modules/home/wayle.nix
    ../../modules/home/zen.nix
    ../../modules/home/rust.nix
  ];
  home.stateVersion = "26.11";
}
