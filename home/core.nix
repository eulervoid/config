# Shell and basic CLI setup, shared by every host including servers.
{
  lib,
  options,
  pkgs,
  username,
  ...
}:
{
  home.username = username;
  home.homeDirectory =
    if pkgs.stdenv.hostPlatform.isDarwin then "/Users/${username}" else "/home/${username}";

  home.packages = with pkgs; [
    jq
    fd
    ripgrep
    eza
    btop
    nerd-fonts.jetbrains-mono
  ];

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # Identity only; commit signing via 1Password lives in modules/home/git.nix
  programs.git = {
    enable = true;
    settings = {
      user.name = "Joshua Peschke";
      user.email = "joshua.peschke@gmail.com";
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    enableVteIntegration = true;
    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
    };
    syntaxHighlighting.enable = true;
    history = {
      ignoreDups = true;
      expireDuplicatesFirst = true;
      extended = true;
      share = false;
      append = true;
    };
    historySubstringSearch = {
      enable = true;
      searchDownKey = "^[[B";
      searchUpKey = "^[[A";
    };
    shellAliases = {
      ls = "eza";
      ll = "eza -l";
      lt = "eza --tree";
      tree = "eza --tree";
      cd = "z";
    };
    initContent = lib.mkOrder 1010 ''
      # Setup zsh
      bindkey -v
      autoload -U edit-command-line
      zle -N edit-command-line
      bindkey -M vicmd e edit-command-line

      # Write each command to the history file when it finishes,
      # instead of only when the shell exits (with its duration)
      setopt INC_APPEND_HISTORY_TIME

      # Ctrl-R searches the whole history file, including commands 
      # from other open shells. fc -ap swaps in a temporary history 
      # list that is dropped on return, so up/down stays local to 
      # this shell.
      fzf-history-widget-global() {
        local file=$HISTFILE
        fc -ap
        fc -R "$file"
        zle fzf-history-widget
      }
      zle -N fzf-history-widget-global
      bindkey -M emacs '^R' fzf-history-widget-global
      bindkey -M viins '^R' fzf-history-widget-global
      bindkey -M vicmd '^R' fzf-history-widget-global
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
  }
  # Option is new in home-manager 26.11; taniyama is still on 26.05
  // lib.optionalAttrs (options.programs.nushell ? loadSessionVariables) {
    loadSessionVariables = true;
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
      scan_timeout = 10;

      character = {
        success_symbol = "[->](bold green)";
        error_symbol = "[->](bold red)";
        vimcmd_symbol = "[<-](bold blue)";
        vimcmd_replace_one_symbol = "[<-](bold red)";
        vimcmd_replace_symbol = "[<-](bold red)";
        vimcmd_visual_symbol = "[<-](bold purple)";
      };

      nodejs.symbol = "🐢 ";
      deno.symbol = "🦕 ";
      rust.symbol = "🦀 ";
      golang.symbol = "🐹 ";

      git_branch.disabled = true;
      git_status.disabled = true;

      custom = {
        git_branch = {
          when = "! jj root --ignore-working-copy >/dev/null 2>&1";
          command = "starship module git_branch";
          style = "";
          format = "$output ";
        };

        git_status = {
          when = "! jj root --ignore-working-copy >/dev/null 2>&1";
          command = "starship module git_status";
          style = "";
          format = "$output ";
        };

        jj_change = {
          description = "The current jj change";
          when = "jj root --ignore-working-copy";
          ignore_timeout = true;
          command = ''
            jj log \
              --color always \
              --config 'colors.prompt_bookmark={fg="magenta",bold=true}' \
              --config 'colors.prompt_parenthesis={fg="bright black"}' \
              --revisions @ --no-graph --ignore-working-copy --limit 1 \
              --template '
                separate(" ",
                  label("prompt_bookmark", "◆"),
                  label("prompt_bookmark", bookmarks),
                  surround(
                    label("prompt_parenthesis", "("),
                    label("prompt_parenthesis", ")"),
                    change_id.shortest(8)
                  ),
                )
              '
          '';
        };

        jj_status = {
          description = "The current jj working copy status";
          when = "jj root --ignore-working-copy";
          ignore_timeout = true;
          command = ''
            jj log \
              --color always \
              --config 'colors.prompt_status_desc={fg="green",bold=true}' \
              --config 'colors.prompt_status_nodesc={fg="yellow",bold=true}' \
              --revisions @ --no-graph --ignore-working-copy --limit 1 \
              --template '
                label(
                  if(description, "prompt_status_desc", "prompt_status_nodesc"),
                  surround("[", "]", concat(if(conflict, "="), if(empty, "", "!"))),
                )
              '
          '';
        };
      };

      format = lib.concatStrings [
        "$username"
        "$hostname"
        "$directory"
        "$nix_shell"
        "\${custom.git_branch}"
        "\${custom.git_status}"
        "\${custom.jj_change}"
        "\${custom.jj_status}"
        "$package"
        "$deno"
        "$nodejs"
        "$golang"
        "$lua"
        "$rust"
        "$zig"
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
}
