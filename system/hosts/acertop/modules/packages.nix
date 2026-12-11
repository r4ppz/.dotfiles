{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    file-roller
    ffmpegthumbnailer
    neovim
    git
    keyd
    cloudflare-warp
  ];
}
