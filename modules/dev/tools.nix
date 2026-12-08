{ pkgs, ... }:
{
  home.packages = with pkgs; [
    neovim
    tmux
    yazi
    kitty
    wezterm

    opencode
    pi-coding-agent

    tailspin
    lnav

    fastfetch
    fzf
    gdu
    witr
    lazydocker

    iamb
    curl
    wget
    openssl
    fd
    jq
    bc
    fswatch

    nvd
    nix-tree

    ast-grep
    ripgrep
    rsync
    tlrc
    yt-dlp
    dua
    glow
    bat
    zoxide
    eza

    file
    xxd
    cyberchef
    poppler-utils
    exiftool

    sqlite
    tesseract
    pkg-config
    imagemagick
    lm_sensors

    p7zip
    unzip
    zip
    unrar

    gh
    git
    delta
    git-filter-repo
    diff-so-fancy
    difftastic
    lazygit
    git-lfs
  ];
}
