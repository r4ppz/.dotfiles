{ pkgs, config, ... }:

{
  boot = {
    tmp.useTmpfs = true;

    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 5;
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
