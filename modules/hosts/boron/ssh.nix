{
  den.aspects.boron.homeManager = { config, ... }: {
    programs.ssh.settings."titanium.lan" = {
      hostname = "titanium.lan";
      user = "gipphe";
      identityFile = config.sensitive.secrets.secrets."boron/sodium.ssh";
    };
  };
}
