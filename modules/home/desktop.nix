# What niri needs besides the desktop shell (wayle.nix): fuzzel (launcher, menus),
# swaylock (lock screen) and cliphist (clipboard history).
# The keybindings are in config/niri/config.kdl.
{
  lib,
  pkgs,
  ...
}:
let
  font = "IBM Plex Sans"; # installed in home/core.nix
  colors = import ./colors.nix;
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
  # Start user services only in niri. The default, graphical-session.target, is also
  # reached in GNOME.
  wayland.systemd.target = "niri.service";

  # Home Manager only starts new services of active targets, and niri.service is not a target.
  # Starting it again leaves niri alone, but starts the services that belong to it.
  home.activation.startNiriServices = lib.hm.dag.entryAfter [ "reloadSystemd" ] ''
    niriSystemctl() {
      XDG_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}" \
        ${pkgs.systemd}/bin/systemctl --user "$@"
    }
    if niriSystemctl --quiet is-active niri.service; then
      run niriSystemctl start --no-block niri.service
    fi
  '';

  home.packages = [
    pkgs.papirus-icon-theme # icons in fuzzel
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
