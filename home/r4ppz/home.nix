{ username, ... }:

{
  imports = [
    ./modules/default.nix
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.05";
  };

  wayland.windowManager.hyprland = {
    enable = false; # see home/r4ppz/modules/links.nix:17
    systemd.enable = true;
  };

  programs.home-manager.enable = true;
}
