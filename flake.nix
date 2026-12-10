{
  description = "My system my rules!";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium-browser = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    bookokrat = {
      url = "github:bugzmanov/bookokrat";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      bookokrat,
      helium-browser,
      neovim-nightly-overlay,
      ...
    }@inputs:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;

      mkHost =
        {
          hostname,
          username,
          hostConfig,
          homeConfig,
        }:
        let
          dotfilesPath = "/home/${username}/.dotfiles";
        in
        nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit
              inputs
              username
              dotfilesPath
              hostname
              ;
          };
          modules = [
            hostConfig
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = {
                  configDir = ./configs;
                  scriptDir = ./scripts;
                  inherit
                    inputs
                    username
                    dotfilesPath
                    hostname
                    ;
                };
                users.${username} = homeConfig;
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        r4ppz-laptop = mkHost {
          hostname = "r4ppz-laptop";
          username = "r4ppz";
          hostConfig = ./system/hosts/r4ppz/configuration.nix;
          homeConfig = ./home/r4ppz.nix;
        };

        # second-host = mkHost {
        #   hostname = "second-host";
        #   username = "other-user";
        #   hostConfig = ./system/hosts/second-host/configuration.nix;
        #   homeConfig = ./home/other-user.nix;
        # };
      };

      devShells = forAllSystems (
        system:
        import ./devshell.nix {
          pkgs = nixpkgs.legacyPackages.${system};
        }
      );

      checks = forAllSystems (
        system:
        import ./checks.nix {
          pkgs = nixpkgs.legacyPackages.${system};
          source = ./.;
        }
      );
    };
}
