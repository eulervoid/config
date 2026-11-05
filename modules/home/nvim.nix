{ pkgs, ... }:
{
  home.file.".config/nvim" = {
    source = ../../config/nvim;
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
