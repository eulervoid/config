# Desktop shell for niri: Wayle (bar, notifications, on-screen display, wallpaper),
# fuzzel (launcher, menus), swaylock (lock screen) and cliphist (clipboard history).
# The keybindings are in config/niri/config.kdl.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  font = "IBM Plex Sans"; # installed in home/core.nix

  # Tokyo Night Moon on a neutral #111111 background. Colors are from tokyonight.nvim.
  # The niri colors in config/niri/config.kdl match these.
  colors = {
    bg = "#111111";
    surface = "#111111";
    elevated = "#1e2030";
    fg = "#c8d3f5";
    fg-muted = "#828bb8";
    primary = "#82aaff";
    red = "#ff757f";
    yellow = "#ffc777";
    green = "#c3e88d";
    blue = "#82aaff";
  };
  hex = lib.removePrefix "#";

  lock = "${lib.getExe pkgs.swaylock} -f";

  clipboard-history = pkgs.writeShellApplication {
    name = "clipboard-history";
    runtimeInputs = with pkgs; [
      cliphist
      fuzzel
      wl-clipboard
    ];
    text = ''
      entry=$(cliphist list | fuzzel --dmenu --with-nth 2 --prompt "Clipboard  ") || exit 0
      printf '%s' "$entry" | cliphist decode | wl-copy
    '';
  };

  session-menu = pkgs.writeShellApplication {
    name = "session-menu";
    runtimeInputs = [ pkgs.fuzzel ];
    text = ''
      choice=$(printf '%s\n' "Lock" "Log out" "Suspend" "Reboot" "Shut down" \
        | fuzzel --dmenu --lines 5 --prompt "Session  ") || exit 0
      case "$choice" in
        "Lock") ${lock} ;;
        "Log out") niri msg action quit --skip-confirmation ;;
        "Suspend") systemctl suspend ;;
        "Reboot") systemctl reboot ;;
        "Shut down") systemctl poweroff ;;
      esac
    '';
  };
in
{
  # Start the services below only in niri. The default, graphical-session.target, is also
  # reached in GNOME.
  wayland.systemd.target = "niri.service";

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

  # Wayle creates these itself on the first start, so replace what's there
  xdg.configFile."wayle/config.toml".force = true;
  xdg.configFile."wayle/styles/index.scss" = {
    source = ../../config/wayle/index.scss;
    force = true;
  };

  home.packages = [
    pkgs.papirus-icon-theme # icons in fuzzel
    pkgs.awww # Wayle starts this to draw the wallpaper
    clipboard-history
    session-menu
  ];

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "${font}:size=14";
        terminal = "ghostty -e";
        icon-theme = "Papirus-Dark";
        prompt = "\"\"";
        placeholder = "Search…";
        lines = 8;
        width = 42;
        line-height = 30;
        horizontal-pad = 24;
        vertical-pad = 20;
        inner-pad = 14;
      };
      border = {
        width = 1;
        radius = 14; # same as in the layer rule in config/niri/config.kdl
        selection-radius = 8;
      };
      colors = {
        background = "${hex colors.bg}cc"; # niri blurs what's behind it
        text = "${hex colors.fg}ff";
        placeholder = "${hex colors.fg-muted}ff";
        prompt = "${hex colors.primary}ff";
        input = "${hex colors.fg}ff";
        match = "${hex colors.primary}ff";
        selection = "${hex colors.primary}26";
        selection-text = "${hex colors.fg}ff";
        selection-match = "${hex colors.primary}ff";
        border = "3b4261ff";
      };
    };
  };

  # Its PAM service is set up by programs.niri in modules/system/niri.nix
  programs.swaylock = {
    enable = true;
    settings = {
      inherit font;
      color = hex colors.bg;
      show-failed-attempts = true;
      indicator-radius = 80;
      indicator-thickness = 6;
      line-uses-inside = true;
      inside-color = hex colors.bg;
      ring-color = "3b4261";
      key-hl-color = hex colors.primary;
      bs-hl-color = hex colors.red;
      text-color = hex colors.fg;
      inside-ver-color = hex colors.bg;
      ring-ver-color = hex colors.primary;
      text-ver-color = hex colors.fg;
      inside-wrong-color = hex colors.bg;
      ring-wrong-color = hex colors.red;
      text-wrong-color = hex colors.red;
      inside-clear-color = hex colors.bg;
      ring-clear-color = hex colors.yellow;
      text-clear-color = hex colors.fg;
      separator-color = "00000000";
    };
  };

  # Lock before going to sleep, and on `loginctl lock-session`
  services.swayidle = {
    enable = true;
    events = {
      before-sleep = lock;
      inherit lock;
    };
  };

  services.cliphist.enable = true;
}
