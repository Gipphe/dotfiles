{
  den.aspects.tweag.ssh.homeManager = { config, ... }: {
    programs.ssh.settings = {
      ${config.sensitive.values.values."tweag.servers.01"} = {
        hostname = config.sensitive.values.values."tweag.servers.01";
        user = config.sensitive.values.values."tweag.username";
        identityFile = config.sensitive.secrets.secrets."pub/tweag-infra.ssh";
      };
      ${config.sensitive.values.values."tweag.servers.02"} = {
        hostname = config.sensitive.values.values."tweag.servers.02";
        user = config.sensitive.values.values."tweag.username";
        identityFile = config.sensitive.secrets.secrets."pub/tweag-infra.ssh";
      };
    };
  };
}
