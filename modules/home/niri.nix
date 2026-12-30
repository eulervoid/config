{ lib, inputs, ... }:
{
  imports = [ inputs.noctalia.homeModules.default ];

  home.file.".config/niri" = {
    source = ../../config/niri;
    recursive = true;
  };

  # config.kdl includes noctalia.kdl, which Noctalia writes its theme colors to.
  # It has to be a writable file, so create it outside of the nix store.
  home.activation.noctaliaNiriTheme = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run mkdir -p "$HOME/.config/niri"
    run touch "$HOME/.config/niri/noctalia.kdl"
  '';

  # Started by niri via spawn-at-startup, see config/niri/config.kdl
  programs.noctalia = {
    enable = true;
    # Tokyo Night Moon on a neutral #111111 background. Colors are from tokyonight.nvim,
    # assigned to roles like in Noctalia's builtin Tokyo-Night.
    customPalettes.tokyonight-moon = {
      version = 2;
      dark = {
        primary = "#82aaff";
        on_primary = "#111111";
        secondary = "#c099ff";
        on_secondary = "#111111";
        tertiary = "#c3e88d";
        on_tertiary = "#111111";
        error = "#ff757f";
        on_error = "#111111";
        surface = "#111111";
        on_surface = "#c8d3f5";
        surface_container = "#1e2030";
        on_surface_variant = "#828bb8";
        outline_variant = "#3b4261";
        hover = "#c3e88d";
        on_hover = "#111111";
        terminal = {
          background = "#111111";
          foreground = "#c8d3f5";
          cursor = "#c8d3f5";
          cursor_text = "#111111";
          selection_bg = "#2d3f76";
          selection_fg = "#c8d3f5";
          normal = {
            black = "#1b1d2b";
            red = "#ff757f";
            green = "#c3e88d";
            yellow = "#ffc777";
            blue = "#82aaff";
            magenta = "#c099ff";
            cyan = "#86e1fc";
            white = "#828bb8";
          };
          bright = {
            black = "#444a73";
            red = "#ff8d94";
            green = "#c7fb6d";
            yellow = "#ffd8ab";
            blue = "#9ab8ff";
            magenta = "#caabff";
            cyan = "#b2ebff";
            white = "#c8d3f5";
          };
        };
      };
    };
    settings = {
      theme = {
        mode = "dark";
        source = "custom";
        custom_palette = "tokyonight-moon";
        # Writes the theme colors to noctalia.kdl
        templates.builtin_ids = [ "niri" ];
      };
      # Let the bar span the full screen width (default is a 100px inset on each side)
      # and end in a straight edge instead of curving into the screen sides.
      bar.default = {
        margin_ends = 0;
        # More room between and around the widgets (defaults: 6, 34)
        widget_spacing = 12;
        # 40 is a whole number of physical pixels at scale 1.25
        thickness = 40;
        # The shadow would darken the top border of the windows below
        shadow = false;
        # Default without the wallpaper button
        start = [
          "launcher"
          "workspaces"
        ];
        radius_bottom_left = 0;
        radius_bottom_right = 0;
      };
      # Plain pills without numbers
      widget.workspaces.show_labels = false;
      # Open panels as separate windows instead of growing out of the bar
      shell.panel = {
        control_center_placement = "floating";
        wallpaper_placement = "floating";
        session_placement = "floating";
      };
      # Blurred wallpaper in niri's overview
      backdrop.enabled = true;
    };
  };
}
