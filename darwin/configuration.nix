{ pkgs, username, ... }:

{
  nix.settings = {
    trusted-users = [
      "root"
      "eulervoid"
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
      "alacritty"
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
      "framer"
      "obsidian"
      "blender"
      "transmission"
      "remarkable"
      "vlc"
      "obs"
      "notion"
      "keka"
      "soulseek"
      "utm"
      "discord"
      "keymapp"
    ];
    brews = [ ];
  };

  system.stateVersion = 4;
}
