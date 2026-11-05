# Full workstation home config. Servers import ./core.nix instead.
{ ... }:
{
  imports = [
    ./core.nix
    ./dev.nix
    ../modules/home/git.nix
    ../modules/home/delta.nix
    ../modules/home/bat.nix
    ../modules/home/nvim.nix
    ../modules/home/ghostty.nix
    ../modules/home/zellij.nix
    ../modules/home/ssh.nix
  ];
}
