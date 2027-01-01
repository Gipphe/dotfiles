{ inputs, ... }: {
  den.aspects.programs.home-assistant = {
    nixos =
      {
        config,
        lib,
        pkgs,
        ...
      }@args:
      let
        inherit (args.pkgs.stdenv.hostPlatform) system;
        pkgs = inputs.nixpkgs.legacyPackages.${system};
        yaml = pkgs.formats.yaml { };
      in
      {
        services = {
          home-assistant = {
            enable = true;
            package = pkgs.home-assistant.overrideAttrs {
              doInstallCheck = false;
            };
            openFirewallForComponents = true;

            customComponents = [
              (pkgs.callPackage ./_dreame.nix { })
              pkgs.home-assistant-custom-components.localthings
            ];

            extraComponents = [
              # Components required to complete the onboarding
              "analytics"
              "google_translate"
              "met"
              "radio_browser"
              "shopping_list"
              # Recommended for fast zlib compression
              # https://www.home-assistant.io/integrations/isal
              "isal"

              "androidtv_remote"
              "cast"
              "kegtron"
              "playstation_network"
              "unifi_discovery"
            ];
            config = {
              # Includes dependencies for a basic setup
              # https://www.home-assistant.io/integrations/default_config/
              default_config = { };
              homeassistant = { };
              http = {
                use_x_forwarded_for = true;
                trusted_proxies = [
                  "127.0.0.1"
                  "::1"
                ];
                server_host = [
                  "0.0.0.0"
                  "::"
                ];
                server_port = 8123;
              };
              lovelace = {
                resources = [ ];
                dashboards = {
                  shield-living-room = {
                    mode = "yaml";
                    title = "SHIELD Living Room";
                    icon = "mdi:remote";
                    show_in_sidebar = true;
                    filename = yaml.generate "shield-living-room.yaml" {
                      views = [
                        {
                          type = "sections";
                          sections = [
                            {
                              type = "grid";
                              cards = [ (import ./_shield-remote.nix { entity = "shield_living_room"; }) ];
                            }
                          ];
                        }
                      ];
                    };
                  };
                  shield-bedroom = {
                    mode = "yaml";
                    title = "SHIELD Bedroom";
                    icon = "mdi:remote";
                    show_in_sidebar = true;
                    filename = yaml.generate "shield-bedroom.yaml" {
                      views = [
                        {
                          type = "sections";
                          sections = [
                            {
                              type = "grid";
                              cards = [ (import ./_shield-remote.nix { entity = "shield"; }) ];
                            }
                          ];
                        }
                      ];
                    };
                  };
                };
              };
            };
          };
          restic.backups.main.paths = [
            "${config.services.home-assistant.configDir}/backups"
          ];
          nginx.virtualHosts."ha.skaug-bakke.no" = {
            forceSSL = true;
            useACMEHost = "skaug-bakke.no";
            locations."/" = {
              proxyPass = "http://127.0.0.1:8123";
              proxyWebsockets = true;
            };
          };
        };
        # localthings is not correctly recognized as writing to memory in the
        # module, so we have to override it here.
        systemd.services.home-assistant.serviceConfig.MemoryDenyWriteExecute = lib.mkForce false;
        networking.firewall.allowedTCPPorts = [
          80
          443
        ];
      };
  };
}
