{
  description = "oscar-os: NixOS configuration";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    disko.url = "github:nix-community/disko/latest";
    disko.inputs.nixpkgs.follows = "nixpkgs";
    lanzaboote.url = "github:nix-community/lanzaboote/v1.2.0";
    lanzaboote.inputs.nixpkgs.follows = "nixpkgs";
    claude-desktop.url = "github:aaddrick/claude-desktop-debian";
    betterfox.url = "github:yokoffing/Betterfox";
    betterfox.flake = false;
  };
  outputs =
    { nixpkgs, ... }@inputs:
    {
      nixosConfigurations.oscar = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          inputs.nixos-hardware.nixosModules.lenovo-thinkpad-x1
          inputs.disko.nixosModules.disko
          ./hosts/oscar/configuration.nix
          ./hosts/oscar/hardware-configuration.nix
          ./hosts/oscar/disk.nix
          ./modules/desktop.nix
          ./modules/security.nix
          ./modules/apps.nix
        ];
      };
    };
}
