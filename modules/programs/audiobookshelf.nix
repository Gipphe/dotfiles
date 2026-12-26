{
  den.aspects.programs.audiobookshelf.nixos = { config, ... }: {
    services = {
      audiobookshelf = {
        enable = true;
        port = 14001;
        openFirewall = true;
      };
      nginx.virtualHosts."audiobookshelf.skaug-bakke.no" = {
        forceSSL = true;
        useACMEHost = "skaug-bakke.no";
        locations."/" = {
          proxyPass = "http://127.0.0.1:${toString config.services.audiobookshelf.port}";
          proxyWebsockets = true;
        };
      };
      restic.backups.main.paths = [ "/var/lib/${config.services.audiobookshelf.dataDir}" ];
    };
  };
}
