{ ... }:
{
  imports = [ ../../home/core.nix ];

  home.stateVersion = "26.05";

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    defaultEditor = true;
  };
}
