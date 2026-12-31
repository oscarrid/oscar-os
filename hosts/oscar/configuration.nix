{ pkgs, ... }:
{
  system.stateVersion = "26.11";
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.systemd.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  zramSwap.enable = true;
  networking.hostName = "oscar";
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/London";
  i18n.defaultLocale = "en_GB.UTF-8";
  console.keyMap = "uk";
  services.xserver.xkb.layout = "gb";
  services.fwupd.enable = true;
  users.users.oscar = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "kvm" ];
    shell = pkgs.fish;
  };
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    allowed-users = [ "@wheel" ];
  };
  programs.nh = {
    enable = true;
    flake = "/home/oscar/oscar-os";
    clean.enable = true;
    clean.extraArgs = "--keep 5 --keep-since 14d";
  };
}
