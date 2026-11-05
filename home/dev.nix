# Workstation tools: languages, dev CLIs and secrets wiring. Not for servers.
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  groups = with pkgs; {
    cli = [
      gh
      xh
      wget
      yazi
      serpl
      television
      watchexec
      ouch
      croc
      dua
      duf
    ];
    json = [
      jq
      jd-diff-patch
      fx
    ];
    vcs = [
      jujutsu
      difftastic
    ];
    backup = [
      rclone
      restic
    ];
    encryption = [
      age
    ];
    nix = [
      nix-init
      nix-update
    ];
    languages = [
      bun
      nodejs_26
      go
      gleam
      uv
      zig
      zls
      steel
    ];
    writing = [
      typst
      tinymist
      harper
    ];
    finance = [
      hledger
      # hledger language server, built from source via flake
      inputs.hledger-lsp.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    media = [
      ffmpeg
      imagemagick
    ];
    misc = [
      kondo # Clean up build artifacts
      caligula # Write disk images to USB sticks
      pastel # color palette tool
    ];
  };
in
{
  options.dev.packageGroups = lib.mkOption {
    type = lib.types.listOf (lib.types.enum (lib.attrNames groups));
    default = lib.attrNames groups;
    description = "Which package groups from home/dev.nix to install.";
  };

  config = {
    home.packages = lib.concatMap (g: groups.${g}) config.dev.packageGroups;

    home.sessionVariables = {
      EDITOR = "nvim";
      # rclone dropbox
      RCLONE_CONFIG_DBX_TYPE = "dropbox";
      RCLONE_CONFIG_DBX_TOKEN = "op://Personal/Dropbox/rclone-token";
      # rclone eulervoid.com
      RCLONE_CONFIG_WEB_TYPE = "sftp";
      RCLONE_CONFIG_WEB_HOST = "op://Personal/eulervoid.com/URL";
      RCLONE_CONFIG_WEB_USER = "op://Personal/eulervoid.com/username";
      RCLONE_CONFIG_WEB_PASS = "op://Personal/eulervoid.com/password-rclone-obscured";
    };

    programs.zsh = {
      shellAliases = {
        rclone = "op run -- rclone";
        vil = "NVIM_APPNAME=nvim-live nvim";
      };
      # Order 1030: after core.nix (1010) and the tool integrations (1000), before aliases (1100)
      initContent = lib.mkOrder 1030 ''
        # Add cargo bin directory to PATH
        export PATH="$PATH:$HOME/.cargo/bin"

        # Add bun bin directory to PATH
        export PATH="$PATH:$HOME/.bun/bin"
      '';
    };

    # programs.beets = {
    #   enable = true;
    #   settings = {
    #     directory = "~/Music/Beets";
    #     library = "~/Music/Beets/library.db";
    #     import = { copy = true; };
    #     paths = {
    #       default = "$artist/$artist - $title";
    #       comp = "$artist/$artist - $title";
    #       singleton = "$artist/$artist - $title";
    #     };
    #     plugins = ["spotify" "fromfilename" "smartplaylist"];
    #     smartplaylist = {
    #       playlist_dir = "~/Music/Beets/_Playlists";
    #       playlists = [{
    #         name = "shell_only.m3u";
    #         query = "comments:shell_only";
    #       }];
    #     };
    #   };
    # };
  };
}
