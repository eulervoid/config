# System settings shared by every host (NixOS and nix-darwin).
{ ... }:
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
    "pipe-operators"
  ];
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 14d";
  };
  nix.optimise.automatic = true;

  # Needed system-wide for zsh as login shell and nix-darwin's PATH setup in /etc/zshenv.
  # Shell config itself (plugins, prompt, completion) lives in home/core.nix.
  programs.zsh = {
    enable = true;
    # home-manager already runs compinit; running it in /etc/zshrc too slows down startup.
    enableCompletion = false;
  };

  # Keep completions for system packages available to home-manager's compinit.
  environment.pathsToLink = [ "/share/zsh" ];
}
