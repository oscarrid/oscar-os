{ config, pkgs, lib, ... }:

{
  # --- Boot ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # --- Networking ---
  networking.hostName = "oscar";
  networking.networkmanager.enable = true;

  # --- Time and locale ---
  time.timeZone = "UTC"; # Set your time zone.
  i18n.defaultLocale = "en_GB.UTF-8";

  # --- Users ---
  # Replace "oscar" with your username, or set your own password with `passwd`.
  users.users.oscar = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "input" ];
    shell = pkgs.bash;
  };

  # --- Unfree packages ---
  # Required for the NVIDIA driver and CLion.
  nixpkgs.config.allowUnfree = true;

  # --- Sound ---
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # --- Nix settings ---
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "25.05"; # Set to the release you installed with. Do not change on upgrade.
}
