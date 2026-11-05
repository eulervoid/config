{ pkgs, ... }:
{
  home.file.".config/ghostty" = {
    source = ../../config/ghostty;
    recursive = true;
  };

  programs.ghostty = {
    # installed via homebrew on MacOS
    enable = if pkgs.stdenv.hostPlatform.isDarwin then false else true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    installBatSyntax = true;
    installVimSyntax = true;
  };
}
