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
        "legacyschemeautoswitcher@joshimukul29.gmail.com"
      ];
    };
    "org/gnome/desktop/wm/keybindings" = {
      switch-to-workspace-left = [ "<Ctrl>Left" ];
      switch-to-workspace-right = [ "<Ctrl>Right" ];
      toggle-overview = [ "<Super>Up" "<Super>Space" ];
    };
  };

  gtk = {
    enable = true;
    theme.name = "adw-gtk3";
    theme.package = pkgs.adw-gtk3;
  };
}
