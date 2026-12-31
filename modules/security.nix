{ config, lib, ... }:
let
  nextdns = "YOUR_NEXTDNS_ID";
in
{
  nixpkgs.config.allowUnfreePredicate =
    p: builtins.elem (lib.getName p) [ "discord" "claude-code" ];
  networking.firewall.enable = true;
  security.apparmor.enable = true;
  security.sudo.execWheelOnly = true;
  users.users.root.hashedPassword = "!";
  boot.loader.systemd-boot.editor = false;
  boot.kernel.sysctl = {
    "kernel.kptr_restrict" = 2;
    "kernel.dmesg_restrict" = 1;
    "kernel.unprivileged_bpf_disabled" = 1;
    "net.core.bpf_jit_harden" = 2;
    "kernel.kexec_load_disabled" = 1;
  };
  networking.networkmanager.wifi.scanRandMacAddress = true;
  networking.networkmanager.wifi.macAddress = "stable-ssid";
  services.mullvad-vpn.enable = true;
  services.mullvad-vpn.gui.enable = true;
  systemd.services.mullvad-settings = {
    wantedBy = [ "multi-user.target" ];
    after = [ "mullvad-daemon.service" ];
    requires = [ "mullvad-daemon.service" ];
    path = [ config.services.mullvad-vpn.package ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      TimeoutStartSec = 60;
    };
    script = ''
      until mullvad status > /dev/null 2>&1; do sleep 1; done
      mullvad relay set location gb
      mullvad tunnel set quantum-resistant on
      mullvad tunnel set ipv6 off
      mullvad lan set block
      mullvad auto-connect set off
      mullvad lockdown-mode set off
    '';
  };
  networking.networkmanager.dns = lib.mkForce "none";
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNS = [
        "45.90.28.0#${nextdns}.dns.nextdns.io"
        "45.90.30.0#${nextdns}.dns.nextdns.io"
      ];
      FallbackDNS = [ ];
      DNSOverTLS = true;
      LLMNR = false;
    };
  };
  programs.firefox.policies.DNSOverHTTPS = {
    Enabled = true;
    ProviderURL = "https://dns.nextdns.io/${nextdns}";
    Fallback = false;
    Locked = true;
  };
  programs.chromium.enable = true;
  programs.chromium.extraOpts = {
    DnsOverHttpsMode = "secure";
    DnsOverHttpsTemplates = "https://dns.nextdns.io/${nextdns}";
  };
}
