{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Hypr stuff
    hyprpolkitagent
    hypridle
    hyprlock
    hyprpaper
    hyprsunset
    hyprpicker

    # Goat
    neovim
    tmux
    yazi
    kitty
    # wezterm
    zoxide
    eza

    # game :0
    tetro-tui
    gamescope
    bottles

    # Browsers
    helium
    firefox
    tor-browser

    # GUI apps
    vscode
    kdePackages.okular
    zathura
    bitwarden-desktop
    gsimplecal
    onlyoffice-desktopeditors
    gnome-disk-utility
    obs-studio
    qbittorrent
    vlc
    imv
    mpv
    qalculate-gtk

    # Layers
    rofi
    grim
    slurp
    swaynotificationcenter
    quickshell

    # TUIs
    bookokrat
    impala
    bluetui
    cliamp
    cloudflare-speed-cli
    dua
    witr
    lazydocker
    # Media
    concord-tui
    circumflex
    newsboat
    aerc
    iamb

    # Harness
    opencode
    pi-coding-agent

    # randog
    pinentry-tty
    rbw
    ollama
    obs-cmd
    trash-cli
    pulseaudio
    wl-clipboard
    libnotify
    playerctl
    brightnessctl
    fastfetch
    fzf
    ripgrep
    rsync
    tlrc
    yt-dlp
    glow
    bat
    ast-grep
    fswatch
    sqlite
    tesseract
    imagemagick
    lm_sensors
    man-pages
    man-pages-posix
    curl
    wget
    openssl
    fd
    jq
    bc
    tailspin
    lnav
    # nix?
    nvd
    nix-tree
    pkg-config
    nix-inspect

    # from cybertime(useful ones)
    file
    xxd
    cyberchef
    poppler-utils
    exiftool

    # archiving stuff
    p7zip
    unzip
    zip
    unrar

    # git related
    gh
    git
    delta
    git-filter-repo
    diff-so-fancy
    difftastic
    lazygit
    git-lfs

    # languages

    (python3.withPackages (
      ps: with ps; [
        # do I even need these? idk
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
