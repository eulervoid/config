{ pkgs, ... }:

{

  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../modules/system/niri.nix
    ../../modules/system/steam.nix
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # hid-parser requires flit_core <4, but nixpkgs builds it with 4.x. It's a dependency
  # of solaar, which also provides the udev rules for hardware.logitech.wireless.
  # Drop this once it's fixed in nixpkgs.
  nixpkgs.overlays = [
    (_final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (pyFinal: pyPrev: {
          hid-parser = pyPrev.hid-parser.override { flit-core = pyFinal.flit-core_3; };
        })
      ];
    })
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 8;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.compressor = "zstd";

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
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

  # Enable official NVIDIA drivers
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.modesetting.enable = true;
  hardware.nvidia.open = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      nvidia-vaapi-driver
      libvdpau-va-gl
      libva-vdpau-driver
    ];
  };

  # Enable GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us-german";
    variant = "";
    options = "";
    extraLayouts.us-german = {
      description = "US with German Umlauts";
      languages = [ "eng" ];
      symbolsFile = pkgs.writeText "us-german" ''
        partial alphanumeric_keys
        xkb_symbols "us-german"
        {
          include "us(basic)"
          // Left Alt types umlauts and Right Alt is Alt, like macos-option-as-alt = right
          // in the ghostty config. The Voyager has the two keys on opposite sides.
          include "level3(lalt_switch)"
          key <RALT> { [ Alt_R, Meta_R ] };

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

  # Enable flatpak
  services.flatpak.enable = true;

  # Add flatpak repo
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    '';
  };

  # Enable logitech support
  hardware.logitech.wireless.enable = true;
  # programs.solaar.enable = true;

  # Enable sound with pipewire.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = false;
  };

  # Docker
  virtualisation.docker.enable = true;
  hardware.nvidia-container-toolkit.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.eulervoid = {
    isNormalUser = true;
    description = "Euler Void";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
    packages = with pkgs; [
      # (blender.override { cudaSupport = true; })
      # telegram-desktop
      gnome-software
    ];
    shell = pkgs.zsh;
    # Same key as ~/.ssh/local_key.pub in modules/home/ssh.nix
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICPlqa7Q1fgZVJwbkOJFqhB3dkZxQeq4k3/Cv6mafvn5"
    ];
  };

  programs.dconf.enable = true;
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "eulervoid" ];
  };
  # Let the 1Password browser extension in Zen talk to the desktop app (unlock, biometrics).
  # 1Password only trusts browsers it knows by process name; mode makes it a real
  # root-owned file instead of a store symlink, which 1Password requires.
  environment.etc."1password/custom_allowed_browsers" = {
    text = ''
      zen
      zen-beta
      .zen-wrapped
      .zen-beta-wrapped
    '';
    mode = "0755";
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
    gcc
    polkit
    polkit_gnome
    xclip
  ];

  # Use nvidia driver for video acceleration
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
  };

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  nix.gc.dates = "weekly";

  system.stateVersion = "26.11";
}
