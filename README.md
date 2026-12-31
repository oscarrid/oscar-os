# oscar-os

NixOS flake configuration

## Contents

- NixOS 26.11, KDE Plasma 6, full-disk encryption
- Firefox, ungoogled-chromium, Discord, Anki, Spotifast, mpv, LibreOffice, Claude Desktop, Claude Code
- Mullvad VPN and NextDNS

## Before installing

- Put your NextDNS ID in `modules/security.nix`
- Set your disk in `hosts/oscar/disk.nix` (it gets wiped)
- Generate your own `hosts/oscar/hardware-configuration.nix`
- Change the username, time zone and keyboard in `hosts/oscar/configuration.nix`
- Not on an X1 Carbon? Delete the `lenovo-thinkpad-x1` line in `flake.nix`

Install steps are in [INSTALL.md](INSTALL.md)
