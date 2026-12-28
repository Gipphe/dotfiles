{ inputs, den, ... }: {
  den.aspects.programs.music-assistant = {
    includes = [ den.aspects.programs.music-assistant.providers._ ];
    nixos = { pkgs, config, ... }: {
      sops.secrets."sodium/music-assistant-vars.json".mode = "0444";
      systemd.services.music-assistant.environment.MASS_APP_VARS_FILE =
        config.sensitive.secrets.secrets."sodium/music-assistant-vars.json";

      services = {
        home-assistant.extraComponents = [ "music_assistant" ];
        music-assistant = {
          enable = true;
          openFirewall = true;
          providers = [
            "airplay"
            "bbc_sounds"
            "builtin"
            "chromecast"
            "hass"
            "hass_players"
            "sendspin"
            "sonos"
            "storytel"
            "wikipedia"
          ];
          package =
            # TODO: Use nixos-unstable edition again once it doesn't fail tests.
            inputs.nixpkgs-music-assistant.legacyPackages.${pkgs.stdenv.hostPlatform.system}.music-assistant.overrideAttrs
              {
                # Tests for music assistant take _ages_.
                doCheck = false;
              };
        };

        nginx.virtualHosts."ma.skaug-bakke.no" = {
          forceSSL = true;
          useACMEHost = "skaug-bakke.no";
          locations."/" = {
            proxyPass = "http://127.0.0.1:8095";
            proxyWebsockets = true;
          };
        };
      };
      # For whatever reason, this port is not added by
      # `services.music-assistant.openFirewall`.
      networking.firewall.allowedTCPPorts = [ 8095 ];
    };
  };
}
