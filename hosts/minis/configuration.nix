{ pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "homeserver";
  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "en_US.UTF-8";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Headless: no X, no sound, no printing, no docs
  documentation.enable = false;
  documentation.nixos.enable = false;
  services.xserver.enable = false;
  services.printing.enable = false;
  fonts.fontconfig.enable = false;
  environment.defaultPackages = [ ];

  zramSwap.enable = true;

  # Reach the box as homeserver.local
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    publish = {
      enable = true;
      addresses = true;
    };
  };

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  users.users.eulervoid = {
    isNormalUser = true;
    description = "Euler Void";
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
    # Same key as ~/.ssh/local_key.pub in modules/ssh.nix
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICPlqa7Q1fgZVJwbkOJFqhB3dkZxQeq4k3/Cv6mafvn5"
    ];
  };

  environment.systemPackages = with pkgs; [
    git
    neovim
    htop
  ];

  services.journald.settings.Journal.SystemMaxUse = "500M";

  nix.settings.trusted-users = [ "@wheel" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  nix.optimise.automatic = true;

  system.stateVersion = "26.05";
}
