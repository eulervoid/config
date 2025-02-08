{ lib, pkgs, username, ... }:
let
  inherit (pkgs) stdenv;
in
{
  home.username = "${username}";
  home.homeDirectory = (
    if stdenv.isDarwin then
      "/Users/${username}"
    else
      "/home/${username}"
  );

  # Check release notes before updating 
  home.stateVersion = "24.11";

  home.packages = with pkgs; [
    gh                # github cli
    bat               # cat with syntax highlighting
    xh                # send http requests
    jq                # json query tool
    jd-diff-patch     # json diff and patch
    jless             # less for json with folding
    fx                # better jless with the option to view strings
    htmlq             # html query tool
    yazi              # cli file browser
    kondo             # clean up build artifacts
    rnr               # batch renamer
    hurl              # http client and testing
    serpl             # project wide search and replace
    direnv 
    unzip
    du-dust
    fd
    ripgrep
    ast-grep
    # ripgrep-all
    eza
    croc
    bacon
    rclone
    restic
    tree
    difftastic
    lazygit
    lazydocker
    age
    wget
    ffmpeg
    ouch            # compression
    nix-init
    nix-update
    nurl
    helix
    hledger

    # programming languages
    deno
    nodejs_22
    pnpm
    bun
    go
    gleam
    uv

    nerd-fonts.jetbrains-mono

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # You can also manage environment variables but you will have to manually
  # source
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/josh/etc/profile.d/hm-session-vars.sh
  #
  # if you don't want to manage your shell through Home Manager.
  home.sessionVariables = {
    EDITOR = "nvim";
    RCLONE_CONFIG_DBX_TYPE = "dropbox";
    RCLONE_CONFIG_DBX_TOKEN = "op://Personal/Dropbox/rclone-token";
    RCLONE_CONFIG_WEB_TYPE = "sftp";
    RCLONE_CONFIG_WEB_HOST = "op://Personal/eulervoid.com/URL";
    RCLONE_CONFIG_WEB_USER = "op://Personal/eulervoid.com/username";
    RCLONE_CONFIG_WEB_PASS = "op://Personal/eulervoid.com/password-rclone-obscured";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    history = {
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
      nvim-live = "NVIM_APPNAME=nvim-live nvim";
      ls = "eza";
      ll = "eza -l";
      lt = "eza --tree";
    };
    initExtra = ''
      # Make sure brew is on the PATH for Apple Silicon
      if [[ $(uname -m) == 'arm64' ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
      fi
      
      # Add cargo bin directory to PATH
      export PATH="$PATH:$HOME/.cargo/bin"
    '';
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };

  programs.nushell = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    nix-direnv.enable = true;
  };

  programs.zellij = {
    enable = true;
    enableZshIntegration = false;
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
        success_symbol = "[—⟶](green)";
        error_symbol = "[—⟶](red)";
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
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    settings = {
      style = "compact";
    };
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
  };

  programs.ssh = {
    enable = true;
    extraConfig = ''
      IdentityAgent "~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
      IdentitiesOnly yes
    '';

    matchBlocks = {
      "github.com" = {
        user = "git";
        extraOptions = {
          "IdentitiesOnly" = "no";
        };
      };
    };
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
