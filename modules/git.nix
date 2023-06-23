{ config, pkgs, lib, ... }:
{
  programs.git = {
    enable = true;
    userName = "Joshua Peschke";
    userEmail = "joshua.peschke@gmail.com";
    lfs.enable = true;
  };
}
