{ pkgs, ... }:

let
  # Colloid Gruvbox GTK Theme
  colloidGruvbox = pkgs.colloid-gtk-theme.override {
    colorVariants = [ "dark" ];
    themeVariants = [ "default" ];
    tweaks = [
      "gruvbox"
      "rimless"
    ];
  };

  gruvboxKvantum = pkgs.gruvbox-kvantum.override {
    variant = "Gruvbox-Dark-Blue";
  };

  # Xft options (X11 / XWayland only; GTK4 has no Xft support)
  gtkXftConfig = {
    gtk-xft-antialias = 1;
    gtk-xft-hinting = 1;
    gtk-xft-hintstyle = "hintfull";
    gtk-xft-rgba = "none";
  };

  # Common GTK opts (mighe be redundant idk)
  gtkCommonConfig = {
    gtk-application-prefer-dark-theme = 1;
  };

  qtctAppearance = {
    Appearance = {
      style = "kvantum";
      icon_theme = "Gruvbox-Plus-Dark";
      standard_dialogs = "xdgdesktopportal";
    };
    Fonts = {
      general = ''"Inter,11"'';
      fixed = ''"JetBrainsMono Nerd Font Mono,11"'';
    };
  };
in
{
  home = {
    packages = with pkgs; [
      nwg-look
      libsForQt5.qtstyleplugin-kvantum
      kdePackages.qtstyleplugin-kvantum
      glib
      nerd-fonts.jetbrains-mono
      noto-fonts
      inter
      liberation_ttf
      carlito
      caladea
      corefonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];

    pointerCursor = {
      enable = true;
      gtk.enable = true;
      package = pkgs.hackneyed;
      name = "Hackneyed";
      size = 24;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Colloid-Dark-Gruvbox";
      enable-animations = true;
      gtk-key-theme = "Emacs";
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style.name = "kvantum";
    qt5ctSettings = qtctAppearance;
    qt6ctSettings = qtctAppearance;

    kvantum = {
      enable = true;
      themes = [ gruvboxKvantum ];
      settings.General.theme = "Gruvbox-Dark-Blue";
    };
  };

  gtk = {
    enable = true;

    theme = {
      name = "Colloid-Dark-Gruvbox";
      package = colloidGruvbox;
    };

    iconTheme = {
      name = "Gruvbox-Plus-Dark";
      package = pkgs.gruvbox-plus-icons;
    };

    font = {
      name = "Inter";
      package = pkgs.inter;
      size = 11;
    };

    cursorTheme = {
      name = "Hackneyed";
      package = pkgs.hackneyed;
      size = 24;
    };

    gtk2.extraConfig = ''
      gtk-xft-antialias=1
      gtk-xft-hinting=1
      gtk-xft-hintstyle="hintfull"
      gtk-xft-rgba="none"
    '';

    gtk3.extraConfig = gtkCommonConfig // gtkXftConfig;
    gtk4.extraConfig = gtkCommonConfig;
  };

  xdg.configFile = {
    "gtk-4.0/assets".source = "${colloidGruvbox}/share/themes/Colloid-Dark-Gruvbox/gtk-4.0/assets";
    "gtk-4.0/gtk.css".source = "${colloidGruvbox}/share/themes/Colloid-Dark-Gruvbox/gtk-4.0/gtk.css";
    "gtk-4.0/gtk-dark.css".source =
      "${colloidGruvbox}/share/themes/Colloid-Dark-Gruvbox/gtk-4.0/gtk-dark.css";
  };

  fonts.fontconfig = {
    enable = true;

    antialiasing = true;
    hinting = "full";
    subpixelRendering = "none";

    defaultFonts = {
      serif = [ "Noto Serif" ];
      sansSerif = [ "Noto Sans" ];
      monospace = [ "JetBrainsMono Nerd Font Mono" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
