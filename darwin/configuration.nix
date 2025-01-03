{ username, ... }:

{
  users.users.${username} = {
    name = "${username}";
    home = "/Users/${username}";
  };

  programs.zsh.enable = true;

  homebrew = {
    enable = true;
    casks = [
      "alacritty"
      "wezterm"
      "raycast"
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
      "ghostty"
    ];
  };

  services.nix-daemon.enable = true;

  system.stateVersion = 5;
}


