{
  den.aspects.programs.home-assistant.nixos = { pkgs, config, ... }: {
    services.home-assistant = {
      enable = true;
      openFirewallForComponents = true;

      customComponents = [ (pkgs.callPackage ./_dreame.nix { }) ];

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

        "kegtron"
        "unifi_discovery"
        "playstation_network"
        "cast"
        "androidtv_remote"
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
            # shield-living-room = {
            #   mode = "yaml";
            #   path = "shield-living-room";
            #   title = "SHIELD Living Room";
            #   type = "panel";
            #   icon = "mdi:map-marker-path";
            # };
          };
        };
      };
    };
    services.restic.backups.main.paths = [
      "${config.services.home-assistant.configDir}/backups"
    ];
    services.nginx.virtualHosts."ha.skaug-bakke.no" = {
      forceSSL = true;
      useACMEHost = "skaug-bakke.no";
      locations."/" = {
        proxyPass = "http://127.0.0.1:8123";
        proxyWebsockets = true;
      };
    };
    networking.firewall.allowedTCPPorts = [
      80
      443
    ];
  };
}
