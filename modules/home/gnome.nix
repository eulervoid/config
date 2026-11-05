{ pkgs, ... }:
{
  home.keyboard.options = [ "compose:menu" ];

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
    "org/gnome/shell" = {
      disable-user-extensions = false;
      enabled-extensions = [
        "appindicatorsupport@rgcjonas.gmail.com"
      ];
    };
    "org/gnome/desktop/wm/keybindings" = {
      switch-input-source = [ ];
      switch-input-source-backward = [ ];
      switch-to-workspace-left = [ "<Ctrl>Left" ];
      switch-to-workspace-right = [ "<Ctrl>Right" ];
    };
    "org/gnome/shell/keybindings" = {
      toggle-overview = [
        "<Ctrl>Up"
        "<Super>Space"
      ];
    };
  };
}
