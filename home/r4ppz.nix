{ username, ... }:

# Ill make this folder based later maybe?

{
  imports = [
    ./modules/default.nix
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.05";
  };

  programs.home-manager.enable = true;
}
