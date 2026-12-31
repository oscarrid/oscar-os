# Install

From the NixOS graphical ISO, with Secure Boot off, inside a copy of this repo at `~/oscar-os`. The third command erases the whole disk. If the second shows an error, stop there.

```
nixos-generate-config --no-filesystems --show-hardware-config > hosts/oscar/hardware-configuration.nix
nix --extra-experimental-features "nix-command flakes" build --dry-run .#nixosConfigurations.oscar.config.system.build.toplevel
sudo nix --extra-experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount --flake .#oscar
sudo nixos-install --flake .#oscar --no-root-passwd
sudo nixos-enter --root /mnt -c "passwd oscar"
sudo cp -r ~/oscar-os /mnt/home/oscar/oscar-os
sudo nixos-enter --root /mnt -c "chown -R oscar:users /home/oscar/oscar-os"
```

## Use

- `nh os switch` applies a change, `nh os switch -u` updates everything
- If an update breaks something, pick the previous entry in the boot menu

## Notes

- Not built or booted yet
- Do not commit your real NextDNS ID to a public repo. DNS will not work until it is set
- Anki: put your AnkiWeb username in `~/.config/anki-sync/username` and sync key in `~/.config/anki-sync/key`. To get the key, log in once under Tools > Preferences > Syncing and open the details of the warning. Never commit either file
- Mullvad: log in once with `mullvad account login`. Its settings go back to those in `modules/security.nix` at each start
- The disk passphrase cannot be recovered. Write it down
- With Mullvad connected, only Firefox and Chromium use NextDNS. Everything else uses Mullvad's DNS
- A Wi-Fi login page may need `DNSOverTLS` set to `"opportunistic"`
- `nixpkgs.config.allowUnfreePredicate` allows only Discord and Claude Code. Claude Desktop is a community repackage of the official Linux app, not supported by Anthropic
- Claude in Chrome: ungoogled-chromium needs the [chromium-web-store](https://github.com/NeverDecaf/chromium-web-store) extension first. If Claude will not connect, use `chromium` instead
- Secure Boot, after the first boot works: run `sudo nix run nixpkgs#sbctl create-keys`, add `./modules/secureboot.nix` to `flake.nix` and run `nh os switch`. Set the firmware to Setup Mode, run `sudo sbctl enroll-keys --microsoft`, then restart
