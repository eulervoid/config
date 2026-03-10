{ ... }:
{
  home.file.".config/ghostty" = {
    source = ../config/ghostty;
    recursive = true;
  };

  # programs.ghostty = {
  #   enable = true;
  #   enableBashIntegration = true;
  #   enableZshIntegration = true;
  # };
}
