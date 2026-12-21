{ inputs, ... }: {
  den.aspects.programs.home-assistant.media-assistant.nixos =
    {
      options,
      pkgs,
      config,
      ...
    }:
    let
      soloists = {
        "x86_64-linux" = pkgs.fetchzip {
          url = "https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
          hash = "";
          stripRoot = false;
        };
        "aarch64-linux" = pkgs.fetchzip {
          url = "https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
          hash = "sha256-3tnokWgMpCJzgDjLTxp3rRVTA/9L2E63TiNFPDUVKUU=";
          stripRoot = false;
        };
      };
      soloist = pkgs.stdenv.mkDerivation {
        pname = "soloist";
        version = "1.4.0.26";
        src = soloists.${pkgs.stdenv.hostPlatform.system};
        installPhase = ''
          mkdir -p $out
          install -D "soloist" "$out/bin/soloist"
        '';
        meta = {
          mainProgram = "soloist";
        };
      };
      soloist-metadata = (pkgs.formats.json { }).generate "soloist.metadata.json" {
        sha256 = soloist.src.hash;
        version_raw = "soloist 1.4.0.26 build 1796040106 (20261130) (gcedbef4d51) (linux/x86_64)";
        # Installed in 2090, so that it basically "never" expires.
        installed_at = 3796045279;
        etag = "";
        version = "1.4.0.26";
        # Built in 2090, so that it basically "never" expires.
        build_timestamp = 3796040106;
      };
    in
    {
      sops.secrets."sodium/music-assistant-vars.json".mode = "0444";

      systemd.services.music-assistant.environment.MASS_APP_VARS_FILE =
        config.sensitive.secrets.secrets."sodium/music-assistant-vars.json";
      # Copy (rather than symlink) so the files are owned by the dynamic user.
      systemd.services.music-assistant.serviceConfig.ExecStartPre = [
        (pkgs.writeShellScript "soloist-setup" ''
          set -eu
          d=/var/lib/music-assistant/soloist
          mkdir -p "$d"
          install -m755 ${soloist}/bin/soloist "$d/soloist"
          install -m644 ${soloist-metadata} "$d/soloist.metadata.json"
        '')
      ];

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
            "sendspin_source"
            "sonos"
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
}
