{ pkgs, lib, username, ... }:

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
    ];
  };

  services.nix-daemon.enable = true;
}


