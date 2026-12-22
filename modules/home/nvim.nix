{ lib, pkgs, ... }:
{
  home.file.".config/nvim" = {
    # lazy.nvim writes its lockfile straight to the repo, see config/nvim/lua/core/lazy.lua
    source = lib.fileset.toSource {
      root = ../../config/nvim;
      fileset = lib.fileset.difference ../../config/nvim (
        lib.fileset.maybeMissing ../../config/nvim/lazy-lock.json
      );
    };
    recursive = true;
  };

  home.packages = with pkgs; [
    tree-sitter
    lua-language-server
    stylua
    typescript-language-server
    tailwindcss-language-server
    pyright
    ruff
    gopls
    rust-analyzer
    nixd
    nixfmt
    prettierd
    oxlint
    oxfmt
  ];

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    defaultEditor = true;
    withNodeJs = true;
    withPython3 = true;
    withRuby = true;
  };
}
