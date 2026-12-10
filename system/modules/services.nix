{ username, ... }:

{
  systemd = {
    services = {
      NetworkManager-wait-online.enable = false;
    };
  };

  services = {
    getty = {
      autologinUser = username;
      loginOptions = "-p -- \\\\u";
    };

    dbus.implementation = "broker";
    gnome.gnome-keyring.enable = true;

    openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = true;
        PermitRootLogin = "no";
      };
    };

    fstrim.enable = true;
    blueman.enable = true;

    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
      alsa.support32Bit = false;
      wireplumber.enable = true;
    };
  };
}
