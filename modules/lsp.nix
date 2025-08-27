{ pkgs, ... }:
{
  home.packages = with pkgs; [
    lua-language-server
    stylua
    typescript-language-server
    tailwindcss-language-server
    pyright
    ruff
    gopls
    rust-analyzer
    nil
    biome
    prettierd
  ];
}
