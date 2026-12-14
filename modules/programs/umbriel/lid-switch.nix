{
  den.aspects.programs.umbriel.lid-switch.homeManager =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      # TODO: Use umbriel to find out how many monitors are attached.
      lid-switch = lib.getExe (
        pkgs.writeNushellApplication {
          name = "lid-switch";
          runtimeInputs = [ config.programs.umbriel.package ];
          text = /* nu */ ''
            def main [action: string] {
              # Use umbriel here instead of the literal '2'
              let num_monitors = 2
              if $num_monitors == 1 {
                if $action == "close" {
                  systemctl suspend
                } else {
                  sleep 1sec
                  umbriel msg dpms-on "eDP-1"
                }
              }
            }
          '';
        }
      );
    in
    {
      programs.umbriel.settings.events = {
        # Sleep on laptop close if no external monitor is attached.
        lid_open = "${lid-switch} open";
        lid_close = "${lid-switch} close";
      };
    };
}
