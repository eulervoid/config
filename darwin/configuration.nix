{ pkgs, lib, inputs, ...}:

{
  nix = {
    useDaemon = true;
    settings.experimental-features = [ "nix-command" "flakes" ];
  };
}
