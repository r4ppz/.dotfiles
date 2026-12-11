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

    (python3.withPackages (
      ps: with ps; [
        requests
        beautifulsoup4
        flask
        websockets
        cryptography
        pycryptodome
        pandas
        numpy
        tqdm
      ]
    ))

    (luajit.withPackages (
      ps: with ps; [
        luarocks
        tiktoken_core
      ]
    ))

    # compilers/runtimes
    nodejs
    bun
    go
    gcc
    zig
    rustc

    # package managers
    # and build stuff
    pipx
    cargo
    pnpm
    gnumake
    maven
    cmake

    # formatters
    prettierd
    stylua
    shfmt
    black
    google-java-format
    nixfmt
    rustfmt

    # linteres
    eslint_d
    checkmake
    statix
    shellcheck
    clippy

    # libs
    lombok
    tree-sitter

    # debug
    delve
    lldb
  ];
}
