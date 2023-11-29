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
      "rio"
      "raycast"
      "1password"
      "1password-cli"
      "telegram"
      "signal"
      "dropbox"
      "figma"
    ];
  };

  services.nix-daemon.enable = true;
}


