{ config, pkgs, ... }:

{

  imports =
    [
      # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  # networking.networkmanager.enable = true;
  # networking.wireless.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable keyd for nice keyboard remapping
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings = {
        main = {
          capslock = "esc";
          leftalt = "leftmeta";
          leftmeta = "layer(alt)";
          # leftmeta = "layer(german)";
        };
        # "german:A" = {
        #   a = "macro(compose a \")";
        #   A = "macro(compose S-a \")";
        #   o = "macro(compose o \")";
        #   O = "macro(compose S-o \")";
        #   u = "macro(compose u \")";
        #   U = "macro(compose S-u \")";
        #   s = "macro(compose s s)";
        #   e = "macro(compose e =)";
        # };
      };
    };
  };

  # Enable official NVIDIA drivers
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.modesetting.enable = true;
  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
    extraPackages = with pkgs; [
      nvidia-vaapi-driver
      libvdpau-va-gl
      vaapiVdpau
    ];
  };

  # Enable GNOME Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver = {
    layout = "us-german";
    xkbVariant = "";
    xkbOptions = "";
    extraLayouts.us-german = {
      description = "US with German Umlauts";
      languages   = [ "eng" ];
      symbolsFile = pkgs.writeText "us-german" ''
        partial alphanumeric_keys
        xkb_symbols "us-german"
        {
          include "us(basic)"
          include "level3(lalt_switch)"

          key <LatS> { [ s, S, ssharp ] };
          key <LatE> { [ e, E, EuroSign ] };
          key <LatU> { [ u, U, udiaeresis, Udiaeresis ] };
          key <LatO> { [ o, O, odiaeresis, Odiaeresis ] };
          key <LatA> { [ a, A, adiaeresis, Adiaeresis ] };
        };
      '';
    };
  };
  
  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable logitech support
  hardware.logitech.wireless.enable = true;
  hardware.logitech.wireless.enableGraphical = true;

  # Enable sound with pipewire.
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = false;
  };

  # Docker 
  virtualisation.docker = {
    enable = true;
    enableNvidia = true;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.eulervoid = {
    isNormalUser = true;
    description = "Euler Void";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      croc
      nushell
      rclone
      ripgrep
      ripgrep-all
      firefox
      deno
      (blender.override { cudaSupport = true; })
      telegram-desktop
    ];
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;
  programs.dconf.enable = true;
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "eulervoid" ];
  };
  security.polkit.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    git
    neovim
    ffmpeg
    pciutils
    file
    gnumake
    gcc
    cudatoolkit
    xorg.xhost
    xorg.xkbcomp
    xorg.setxkbmap
    adw-gtk3
    gnomeExtensions.appindicator
    gnomeExtensions.legacy-gtk3-theme-scheme-auto-switcher
    polkit
    polkit_gnome
    xclip
  ];

  # Use nvidia driver for video acceleration
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
  };

  services.udev.packages = with pkgs; [
    gnome.gnome-settings-daemon
  ];

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    openFirewall = true;
  };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  system.stateVersion = "23.05"; # Leave in place

}
