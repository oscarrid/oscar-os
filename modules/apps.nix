{ config, pkgs, lib, ... }:

{
  # --- VPN ---
  services.mullvad-vpn.enable = true; # Runs mullvad-daemon as a service.

  # --- Applications ---
  environment.systemPackages = with pkgs; [
    firefox
    jetbrains.clion
    mullvad-vpn # GUI client. The service above runs the daemon.
    simplex-chat-desktop
    anki
    bleachbit
    okular
    thunderbird
  ];
}
