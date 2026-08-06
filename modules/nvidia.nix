{ config, pkgs, lib, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true; # Needed for Steam/Wine and some apps. Remove if unused.
  };

  hardware.nvidia = {
    # Use the proprietary driver
    modesetting.enable = true; # Required for Wayland (Plasma and niri).
    powerManagement.enable = false; # Set true only on laptops with power issues.
    open = false; # false = proprietary kernel module. true = open kernel module (Turing+).
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
}
