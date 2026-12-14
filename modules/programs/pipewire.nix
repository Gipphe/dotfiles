{
  den.aspects.programs.pipewire = {
    homeManager = { pkgs, ... }: {
      home.packages = [ pkgs.wireplumber ];
    };
    nixos = {
      # Enable sound with pipewire.
      security.rtkit.enable = true;
      services = {
        pipewire = {
          enable = true;
          audio.enable = true;
          alsa = {
            enable = true;
            support32Bit = true;
          };
          pulse.enable = true;
          wireplumber.enable = true;
        };
      };
    };

    higher-quantum.nixos = { lib, ... }: {
      services.pipewire.extraConfig = {
        client."10-resample"."stream.properties"."resample.quality" = 10;
        # higher quantum to fix audio crackling
        pipewire."92-quantum" = {
          "context.properties" = {
            "default.clock.rate" = 48000;
            "default.clock.quantum" = 256;
            "default.clock.min-quantum" = 256;
            "default.clock.max-quantum" = 512;
          };
        };
        pipewire-pulse."92-quantum" =
          let
            qr = "256/48000";
          in
          {
            "context.properties" = [
              {
                name = "libpipewire-module-protocol-pulse";
                args = { };
              }
            ];
            "pulse.properties" = lib.genAttrs [
              "pulse.default.req"
              "pulse.min.req"
              "pulse.max.req"
              "pulse.min.quantum"
              "pulse.max.quantum"
            ] (_: qr);
            "stream.properties" = {
              "node.latency" = qr;
            };
          };
      };
    };
  };
}
