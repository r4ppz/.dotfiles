{ inputs, ... }:

{
  nixpkgs.overlays = [
    inputs.helium-browser.overlays.default
    inputs.neovim-nightly-overlay.overlays.default

    (final: prev: {
      waybar = prev.waybar.overrideAttrs (old: {
        doCheck = false;
        mesonFlags = (old.mesonFlags or [ ]) ++ [ "-Dtests=disabled" ];
      });

      # https://github.com/bugzmanov/bookokrat/releases/tag/v0.3.14
      bookokrat =
        inputs.bookokrat.packages.${prev.stdenv.hostPlatform.system}.default.overrideAttrs
          (old: rec {
            version = "0.3.14";
            src = prev.fetchFromGitHub {
              owner = "bugzmanov";
              repo = "bookokrat";
              tag = "v${version}";
              hash = "sha256-mnP7GChMKEvCGV+Gb0X8twx4w/IDChOtcLZBbrCDMJQ=";
            };
            doCheck = false;
          });

      # https://github.com/chojs23/concord/releases/tag/v2.7.4
      concord-tui = prev.concord-tui.overrideAttrs (old: rec {
        version = "2.7.4";
        src = prev.fetchFromGitHub {
          owner = "chojs23";
          repo = "concord";
          tag = "v${version}";
          hash = "sha256-h43tsdw/ceF8jyxcEcunA2X0rX8cZgl8m0BBhebJ+dI=";
        };
        cargoHash = "sha256-3FWnefWJtV1LRyuAFlFg7tIlp3Ntv8VGfi6zYQ9Y4do=";
        doCheck = false;
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
          prev.git
          prev.cmake
        ];
      });
    })
  ];
}
