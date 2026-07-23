{
  lib,
  pkgs,
  username,
  ...
}:
let
  inherit (pkgs) stdenv;
in
{
  home.username = "${username}";
  home.homeDirectory = if stdenv.isDarwin then "/Users/${username}" else "/home/${username}";

  # Check release notes before updating
  home.stateVersion = "24.11";

  home.packages = with pkgs; [
    gh # github cli
    bat # cat with syntax highlighting
    xh # send http requests
    jq # json query tool
    jd-diff-patch # json diff and patch
    fx # better jless with the option to view strings
    htmlq # html query tool
    yazi # cli file browser
    kondo # clean up build artifacts
    # disabled because test of ast-grep was failing
    serpl # project wide search and replace
    jujutsu # git compatible vcs
    fd
    ripgrep
    eza
    croc
    rclone
    restic
    tree
    difftastic
    delta
    lazygit
    lazydocker
    age
    wget
    ffmpeg
    ouch # compression
    nix-init
    nix-update
    hledger
    btop
    dua # disk usage analyzer
    duf # disk usage (system wide)
    television
    watchexec
    grex
    harper

    # image tools
    imagemagick
    ghostscript
    mermaid-cli

    # beets

    # programming languages
    deno
    bun
    nodejs_24
    go
    gleam
    uv
    zig
    zls

    caligula # Write disk images to USB sticks
    pastel # color palette tool

    # nerd font
    nerd-fonts.jetbrains-mono
  ];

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

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    enableVteIntegration = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      ignoreDups = true;
      expireDuplicatesFirst = true;
      extended = true;
    };
    historySubstringSearch = {
      enable = true;
      searchDownKey = "^[[B";
      searchUpKey = "^[[A";
    };
    shellAliases = {
      rclone = "op run -- rclone";
      vil = "NVIM_APPNAME=nvim-live nvim";
      ls = "eza";
      ll = "eza -l";
      lt = "eza --tree";
      cd = "z";
    };
    initContent = ''
      # Setup zsh
      bindkey -v
      export KEYTIMEOUT=1
      autoload -U edit-command-line
      zle -N edit-command-line
      bindkey -M vicmd v edit-command-line

      # Make sure brew is on the PATH for Apple Silicon
      if [[ $(uname -m) == 'arm64' ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
      fi

      # Add cargo bin directory to PATH
      export PATH="$PATH:$HOME/.cargo/bin"

      # Add bun bin directory to PATH
      export PATH="$PATH:$HOME/.bun/bin"
    '';
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };

  programs.nushell = {
    enable = true;
    configFile = {
      text = ''
        $env.config.show_banner = false
      '';
    };
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    nix-direnv.enable = true;
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    enableBashIntegration = true;
    settings = {
      add_newline = true;
      scan_timeout = 5;
      character = {
        success_symbol = "[->](green)";
        error_symbol = "[->](red)";
      };
      nodejs.symbol = "🐢 ";
      deno.symbol = "🦕 ";
      rust.symbol = "🦀 ";
      golang.symbol = "🐹 ";
      format = lib.concatStrings [
        "$username"
        "$hostname"
        "$directory"
        "$nix_shell"
        "$git_branch"
        "$git_status"
        "$package"
        "$deno"
        "$nodejs"
        "$golang"
        "$lua"
        "$rust"
        "\n"
        "$character"
      ];
    };
  };

  programs.carapace = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    enableBashIntegration = true;
  };

  programs.atuin = {
    enable = false;
    # enable = true;
    # enableZshIntegration = true;
    # enableNushellIntegration = true;
    # settings = {
    #   style = "compact";
    #   invert = true;
    #   show_help = false;
    # };
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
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
}
