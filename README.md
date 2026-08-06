# oscar-os

NixOS flake configuration

## Contents

- KDE Plasma 6 and Niri
- NVIDIA proprietary driver
- Firefox, CLion, Mullvad VPN, SimpleX, Anki, BleachBit, Okular, Thunderbird

## Structure

```
flake.nix
hosts/oscar/configuration.nix
modules/desktop.nix
modules/nvidia.nix
modules/apps.nix
```

## Notes

- `nixpkgs.config.allowUnfree` set to `true` - required for NVIDIA driver and for CLion
- `hardware.nvidia.open` set to `false` (proprietary kernel module)
