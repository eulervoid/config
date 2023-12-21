{ username, ... }:

{
  users.users.${username} = {
    name = "${username}";
    home = "/Users/${username}";
  };

  programs.zsh.enable = true;

  homebrew = {
    enable = true;
    autoupdate = true;
    casks = [
      "alacritty"
      "rio"
      "raycast"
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
      "remarkable"
    ];
  };

  services.nix-daemon.enable = true;
}


