{ config, pkgs, lib, ... }:

{
  # --- Display manager ---
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;

  # --- KDE Plasma 6 ---
  services.desktopManager.plasma6.enable = true;

  # --- Niri (scrollable-tiling Wayland compositor) ---
  # Appears as a session option in SDDM alongside Plasma.
  programs.niri.enable = true;

  # --- XDG portals ---
  # Plasma and niri each register their own portal backend.
  # xdg.portal.enable is turned on automatically by these modules.
}
