# Desktop shell for niri: Wayle (bar, notifications, on-screen display, wallpaper).
{
  config,
  pkgs,
  ...
}:
let
  font = "IBM Plex Sans"; # installed in home/core.nix
  colors = import ./colors.nix;
in
{
  # Changes made in Wayle's settings window are saved to ~/.config/wayle/runtime.toml and
  # take precedence over these.
  services.wayle = {
    enable = true;
    settings = {
      general = {
        font-sans = font;
        font-mono = "JetBrainsMono Nerd Font";
      };
      bar = {
        padding = 0.0;
        button-variant = "basic";
        button-bg-opacity = 0;
        button-icon-size = 0.8;
        layout = [
          {
            monitor = "*";
            left = [ "niri-workspaces" ];
            center = [ "clock" ];
            right = [
              "media"
              "systray"
              "volume"
              "network"
              "notifications"
              "dashboard"
            ];
          }
        ];
      };
      styling = {
        scale = 1.0;
        palette = colors;
      };
      modules = {
        clock.format = "%a %d %b  %H:%M";
        weather.time-format = "24h";
      };
      wallpaper.monitors = [
        {
          name = "HDMI-A-4";
          wallpaper = "${config.home.homeDirectory}/Pictures/tokyonight-gradient.png";
        }
      ];
    };
  };

  # Draw in software. Wayle defaults to GTK's OpenGL renderer, which is suspected of sometimes
  # leaving the workspace indicator half painted on NVIDIA.
  systemd.user.services.wayle.Service.Environment = [ "GSK_RENDERER=cairo" ];

  # Wayle creates these itself on the first start, so replace what's there
  xdg.configFile."wayle/config.toml".force = true;
  xdg.configFile."wayle/styles/index.scss" = {
    source = ../../config/wayle/index.scss;
    force = true;
  };

  # Keybindings and window rules, included by config/niri/config.kdl
  xdg.configFile."niri/shell.kdl".source = ../../config/wayle/niri.kdl;

  home.packages = [
    pkgs.awww # Wayle starts this to draw the wallpaper
  ];
}
