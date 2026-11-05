{ ... }:
{
  home.file.".config/bat" = {
    source = ../../config/bat;
    recursive = true;
  };

  programs.bat = {
    enable = true;
    config = {
      theme = "tokyonight_moon";
    };
  };
}
