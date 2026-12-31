{ inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.users.oscar = {
    home.stateVersion = "26.11";
    programs.anki = {
      enable = true;
      language = "en_GB";
      theme = "followSystem";
      profiles."User 1" = {
        default = true;
        sync = {
          autoSync = true;
          syncMedia = true;
          usernameFile = "/home/oscar/.config/anki-sync/username";
          keyFile = "/home/oscar/.config/anki-sync/key";
        };
      };
    };
  };
}
