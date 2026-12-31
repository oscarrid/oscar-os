{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
  addon = slug: {
    installation_mode = "normal_installed";
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
  };
in
{
  environment.systemPackages = with pkgs; [
    discord
    anki
    spotifast
    ungoogled-chromium
    (mpv.override {
      scripts = with mpvScripts; [ uosc thumbfast mpris ];
    })
    libreoffice-qt
    easyeffects
    claude-code
    inputs.claude-desktop.packages.${system}.claude-desktop-fhs
    ripgrep
    fd
    bat
    btop
    jq
    unzip
    wl-clipboard
    yt-dlp
    ffmpeg
    restic
    gcc
    gnumake
    python3
    kdePackages.kcalc
    kdePackages.filelight
    kdePackages.partitionmanager
  ];
  programs.firefox = {
    enable = true;
    languagePacks = [ "en-GB" ];
    autoConfig = builtins.replaceStrings [ "user_pref(" ] [ "defaultPref(" ] (
      builtins.readFile "${inputs.betterfox}/user.js"
    );
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      OfferToSaveLogins = false;
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = addon "ublock-origin";
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = addon "bitwarden-password-manager";
      };
    };
  };
  programs.fish.enable = true;
  programs.starship.enable = true;
  programs.zoxide.enable = true;
  programs.git.enable = true;
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };
  programs.direnv.enable = true;
  environment.etc."mpv/mpv.conf".text = ''
    hwdec=auto-safe
    osc=no
    save-position-on-quit=yes
    slang=en
    sub-auto=fuzzy
  '';
}
