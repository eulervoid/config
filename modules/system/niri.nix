{ pkgs, ... }:
{
  # Registers a niri session with the display manager (selectable in GDM)
  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    xwayland-satellite # X11 apps, spawned by niri on demand
  ];

  # Services used by Wayle's wifi, bluetooth, battery and power profile widgets
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # Keep the NVIDIA driver from reserving large amounts of VRAM in niri
  # https://niri-wm.github.io/niri/Nvidia
  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-limit-free-buffer-pool-in-wayland-compositors.json".text =
    builtins.toJSON {
      rules = [
        {
          pattern = {
            feature = "procname";
            matches = "niri";
          };
          profile = "Limit Free Buffer Pool On Wayland Compositors";
        }
      ];
      profiles = [
        {
          name = "Limit Free Buffer Pool On Wayland Compositors";
          settings = [
            {
              key = "GLVidHeapReuseRatio";
              value = 0;
            }
          ];
        }
      ];
    };
}
