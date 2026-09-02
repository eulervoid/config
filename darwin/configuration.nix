{ pkgs, username, ... }:

{
  nix.settings = {
    trusted-users = [
      "root"
      "eulervoid"
    ];
    substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  system.primaryUser = "eulervoid";

  users.users.${username} = {
    name = "${username}";
    home = "/Users/${username}";
    shell = pkgs.nushell;
  };

  programs.zsh.enable = true;

  homebrew = {
    enable = true;
    casks = [
      "ghostty"
      "raycast"
      "mullvad-vpn"
      "1password"
      "1password-cli"
      "telegram"
      "signal"
      "slack"
      "spotify"
      "dropbox"
      "figma"
      "obsidian"
      "blender"
      "transmission"
      "vlc"
      "obs"
      "notion"
      "keka"
      "soulseek"
      "utm"
      "discord"
      "keymapp"
      "blackhole-2ch"
    ];
    brews = [ ];
  };

  system.stateVersion = 4;
}
