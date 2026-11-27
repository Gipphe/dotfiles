{
  den.aspects.programs.reverse-proxy.nixos = { config, ... }: {
    security.acme.acceptTerms = true;
    security.acme.certs."skaug-bakke.no" = {
      domain = "*.skaug-bakke.no";
      dnsProvider = "domeneshop";
      credentialFiles = {
        DOMENESHOP_API_TOKEN_FILE = config.sensitive.secrets.secrets."pub/domeneshop-api-token.txt";
        DOMENESHOP_API_SECRET_FILE = config.sensitive.secrets.secrets."pub/domeneshop-api-secret.txt";
      };
      group = "nginx";
      # The Firewalla dnsmasq override for skaug-bakke.no has no SOA/TXT records,
      # which breaks lego's zone detection. Query a public resolver instead.
      dnsResolver = "1.1.1.1:53";
      # The Firewalla intercepts port 53 to external servers, so lego's direct
      # (non-recursive) queries to the authoritative nameservers get SERVFAIL
      # from dnsmasq. Wait a fixed time instead of polling (this makes lego skip
      # its propagation checks; don't combine with --dns.propagation-disable-*,
      # lego rejects that); Let's Encrypt validates against the real nameservers.
      extraLegoFlags = [
        "--dns.propagation-wait"
        "120s"
      ];
    };

    services.nginx = {
      enable = true;
      recommendedProxySettings = true;
      recommendedTlsSettings = true;
    };
  };
}
