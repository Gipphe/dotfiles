{ inputs, ... }: {
  den.aspects.programs.home-assistant.media-assistant.nixos =
    {
      options,
      pkgs,
      config,
      ...
    }:
    {
      services.home-assistant.extraComponents = [ "music_assistant" ];
      systemd.services.music-assistant.environment.MASS_APP_VARS_FILE =
        config.sensitive.secrets.secrets."sodium/music-assistant-vars.json";
      sops.secrets."sodium/music-assistant-vars.json".mode = "0444";
      services.music-assistant = {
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
          "sendspin_source"
          "spotify"
          "spotify_connect"
          "storytel"
          "wikipedia"
        ];
        # TODO: Remove once this is merged into nixos-unstable:
        # https://nixpk.gs/pr-tracker.html?pr=592292
        package =
          if options.boot.loader ? raspberry-pi then
            inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system}.music-assistant
          else
            pkgs.music-assistant;
      };
      # For whatever reason, this port is not added by
      # `services.music-assistant.openFirewall`.
      networking.firewall.allowedTCPPorts = [ 8095 ];

      services.nginx.virtualHosts."ma.skaug-bakke.no" = {
        forceSSL = true;
        useACMEHost = "skaug-bakke.no";
        locations."/" = {
          proxyPass = "http://127.0.0.1:8095";
          proxyWebsockets = true;
        };
      };
    };
}
