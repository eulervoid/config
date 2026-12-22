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
    settings = {
      theme = {
        mode = "dark";
        # Writes the theme colors to noctalia.kdl
        templates.builtin_ids = [ "niri" ];
      };
      # Blurred wallpaper in niri's overview
      backdrop.enabled = true;
    };
  };
}
