{
  den.aspects.programs.grocy.nixos =
    { config, ... }:
    let
      hostName = "grocy.skaug-bakke.no";
    in
    {
      services = {
        grocy = {
          enable = true;
          inherit hostName;
          nginx.enableSSL = false;
        };
        nginx.virtualHosts.${hostName} = {
          forceSSL = true;
          useACMEHost = "skaug-bakke.no";
          locations."/" = {
            proxyPass = "http://127.0.0.1:9000";
            proxyWebsockets = true;
          };
        };
        restic.backups.main.paths = [ config.services.grocy.dataDir ];
      };
    };
}
