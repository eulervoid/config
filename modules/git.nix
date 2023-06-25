{ config, pkgs, lib, ... }:
{
  programs.git = {
    enable = true;
    lfs.enable = true;
    userName = "Joshua Peschke";
    userEmail = "joshua.peschke@gmail.com";
    extraConfig = {
      init.defaultBranch = "main";
    };
  };
}
