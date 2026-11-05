{ ... }:
let
  gutter = "#3b4261";
  red = "#e26a75";
  darkRed = "#221010";
  minus = "syntax ${darkRed}";
  green = "#b8db87";
  darkGreen = "#102010";
  plus = "syntax ${darkGreen}";
in
{
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      syntax-theme = "ansi";
      navigate = true;
      line-numbers = true;
      side-by-side = false;
      wrap-max-lines = 4;
      file-decoration-style = "${gutter} ol";
      hunk-header-decoration-style = "${gutter} box";
      line-numbers-left-style = gutter;
      line-numbers-right-style = gutter;
      line-numbers-plus-style = green;
      line-numbers-minus-style = red;
      line-numbers-zero-style = gutter;
      minus-style = minus;
      minus-non-emph-style = minus;
      minus-empty-line-marker-style = minus;
      minus-emph-style = "${red} #550000";
      plus-style = plus;
      plus-non-emph-style = plus;
      plus-empty-line-marker-style = plus;
      plus-emph-style = "${green} #005500";
    };
  };
}
