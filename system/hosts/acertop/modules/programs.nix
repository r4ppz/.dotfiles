{ pkgs, ... }:

{
  programs = {
    ydotool = {
      enable = true;
      group = "input";
    };

    hyprland = {
      enable = true;
      xwayland.enable = true;
      withUWSM = false;
    };

    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
        thunar-media-tags-plugin
      ];
    };

    xfconf.enable = true;
  };
}
