{ dotfilesPath, ... }:

{
  programs = {
    fzf = {
      fuzzyCompletion = true;
      keybindings = true;
    };

    zsh.enable = true;

    nix-ld = {
      enable = false; # might need later
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
      settings = {
        global.hide_env_diff = true;
      };
    };

    nh = {
      enable = true;
      flake = dotfilesPath;
      clean = {
        enable = true;
        extraArgs = "--keep-since 7d --keep 3";
      };
    };

    virt-manager.enable = true;
    dconf.enable = true;
  };
}
