{ username, ... }:
{
  nix.settings = {
    trusted-users = [
      "root"
      username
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
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 14d";
  };
  nix.optimise.automatic = true;

  system.primaryUser = username;

  users.users.${username} = {
    name = username;
    home = "/Users/${username}";
  };

  homebrew = {
    enable = true;
    enableZshIntegration = true;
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
      "keka"
      "soulseek"
      "utm"
      "discord"
      "keymapp"
      "blackhole-2ch"
    ];
    brews = [ ];
  };

  system.stateVersion = 7;
  ids.gids.nixbld = 30000;
}
