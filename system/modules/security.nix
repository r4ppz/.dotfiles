_:

{
  security = {
    rtkit.enable = true;
    pam.services = {
      login.enableGnomeKeyring = true;
      hyprlock.enableGnomeKeyring = true;
    };
    polkit = {
      enable = true;
      extraConfig = ''
        polkit.addRule(function(action, subject) {
          if (
            subject.isInGroup("wheel") &&
            action.id.indexOf("org.freedesktop.login1.") === 0
          ) {
            return polkit.Result.YES;
          }
        });
      '';
    };
  };
}
