{ pkgs, ... }:
{
  home.packages = with pkgs; [
    lua-language-server 
    pyright
    ruff
    typescript-language-server
    gopls
    rust-analyzer
    nil
    biome
    prettierd
    stylua
  ];
}
