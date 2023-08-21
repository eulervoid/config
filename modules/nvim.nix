{ config, pkgs, lib, ... }:
{
  home.file.".config/nvim" = {
    source = ../config/nvim;
    recursive = true;
  };

  # home.activation = {
  #   nvimLiveActivation = lib.hm.dag.entryAfter ["writeBoundary"] ''
  #     $DRY_RUN_CMD ln -s $VERBOSE_ARG \
  #       ${builtins.toPath ../config/nvim} $HOME
  #   '';
  # };

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    defaultEditor = true;
  };
}
