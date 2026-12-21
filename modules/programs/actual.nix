{ inputs, ... }: {
  den.aspects.programs.actual = {
    server.nixos = { config, pkgs, ... }: {
      services.actual = {
        enable = true;
        package = inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system}.actual-server;
        settings.port = 14123;
      };
      services.restic.backups.main.paths = [ config.services.actual.settings.dataDir ];
      services.nginx.virtualHosts."actual.skaug-bakke.no" = {
        forceSSL = true;
        useACMEHost = "skaug-bakke.no";
        locations."/" = {
          proxyPass = "http://127.0.0.1:${toString config.services.actual.settings.port}";
          proxyWebsockets = true;
        };
      };
    };

    client.homeManager = { pkgs, ... }: {
      home.packages = [ pkgs.actual-client ];
    };
  };
}
