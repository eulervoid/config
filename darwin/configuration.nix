{ pkgs, lib, username, ... }:

{
  users.users.${username} = {
    name = "${username}";
    home = "/Users/${username}";
  };

  programs.zsh.enable = true;

  services.nix-daemon.enable = true;
}


