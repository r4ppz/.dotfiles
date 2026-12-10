{ pkgs, ... }:

{
  services = {
    cloudflare-warp.enable = true;
    tumbler.enable = true;
    gvfs.enable = true;
    irqbalance.enable = true;
    thermald.enable = true;

    logind.settings.Login = {
      HandlePowerKey = "ignore";
    };

    ananicy = {
      enable = true;
      package = pkgs.ananicy-cpp;
      rulesProvider = pkgs.ananicy-rules-cachyos;
    };

    auto-cpufreq = {
      enable = true;
      settings = {
        charger = {
          governor = "performance";
          turbo = "always";
          energy_performance_preference = "performance";
        };
        battery = {
          governor = "powersave";
          turbo = "auto";
          energy_performance_preference = "balance_power";
        };
      };
    };

    keyd = {
      enable = true;
      keyboards = {
        default = {
          ids = [ "*" ];
          settings = {
            main = {
              capslock = "esc";
              esc = "grave";
            };
            control = {
              m = "enter";
            };
          };
        };
        external = {
          ids = [ "258a:002a" ];
          settings = {
            main = {
              capslock = "esc";
              esc = "grave";
              grave = "home";
              home = "power";
              rightalt = "leftmeta";
            };
            control = {
              m = "enter";
            };
          };
        };
        laptop = {
          ids = [ "0001:0001" ];
          settings = {
            main = {
              capslock = "esc";
              kp8 = "up";
              kp5 = "down";
              kp4 = "left";
              kp6 = "right";
            };
            control = {
              m = "enter";
            };
          };
        };
      };
    };

    udev.extraRules = ''
      SUBSYSTEM=="backlight", ACTION=="add", RUN+="${pkgs.coreutils}/bin/chmod g+w /sys/class/backlight/%k/brightness"
      SUBSYSTEM=="backlight", ACTION=="add", RUN+="${pkgs.coreutils}/bin/chgrp video /sys/class/backlight/%k/brightness"
    '';
  };
}
