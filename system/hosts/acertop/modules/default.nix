{ ... }:

{
  imports = [
    ./overlays.nix
    ./kernel.nix
    ./services.nix
    ./filesystem.nix
    ./hardware.nix
    ./portal.nix
    ./packages.nix
    ./programs.nix
    ./env.nix
  ];
}
