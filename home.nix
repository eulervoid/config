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
    gdu               # disk usage explorer
    direnv 
    unzip
    du-dust
    fd
    ripgrep
    ast-grep
    ripgrep-all
    eza
    croc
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

    # nerd font
    nerd-fonts.jetbrains-mono
  ];

  home.file = {
    ".ssh/git_key.pub".text = ''
      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPrAsylfsskRpp/VpzZW+kEDGUMTWnIzbaLZbE7lbijl
    '';

    ".ssh/server4_hetzner_key.pub".text = ''
      ssh-ed25519 REDACTED_KEY
    '';

    ".ssh/server1_hetzner_key.pub".text = ''
      ssh-ed25519 REDACTED_KEY
    '';

    ".ssh/local_key.pub".text = ''
      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICPlqa7Q1fgZVJwbkOJFqhB3dkZxQeq4k3/Cv6mafvn5
    '';
  };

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
    initContent = ''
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
    '';

    matchBlocks = {
      "github.com" = {
        user = "git";
        identityFile = "~/.ssh/git_key.pub";
      };
      # "server4-hetzner" = {
      #   hostname = "";
      #   identityFile = "~/.ssh/server4_hetzner_key.pub";
      # };
      "server1-hetzner" = {
        hostname = "REDACTED_IP";
        identityFile = "~/.ssh/server1_hetzner_key.pub";
      };
      "192.168.178.*" = {
        identityFile = "~/.ssh/local_key.pub";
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
