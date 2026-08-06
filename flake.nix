{
  description = "oscar-os: NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations.oscar = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/oscar/configuration.nix
          ./hosts/oscar/hardware-configuration.nix
          ./modules/desktop.nix
          ./modules/nvidia.nix
          ./modules/apps.nix
        ];
      };
    };
}
