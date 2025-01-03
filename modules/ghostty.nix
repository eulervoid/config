{ ... }:
{
  home.file.".config/ghostty" = {
    source = ../config/ghostty;
    recursive = true;
  };
}
