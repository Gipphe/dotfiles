{
  den.aspects.programs.umbriel.homeManager = { config, ... }: {
    programs.umbriel.settings = {
      appearance = {
        title_bar = {
          mode = "negotiated";
        };
        # gaps_in = 2;
        # gaps_out = 2;
        border_width = 1;
        corner_radius = 6;

        blur = {
          enabled = true;
          radius = 3;
        };
      };

      colors = {
        border = {
          focused = "#c6a0f6FF";
          unfocused = "#00000088";
        };
      };

      include.files =
        map (x: "${config.programs.umbriel.package}/share/umbriel/effects/${x}/effect.toml")
          [
            "animation/reveal"
            "animation/squash"
            "animation/workspace_wipe"
            "border/pulse"
          ];

      effects.border = "pulse";

      animation = {
        enabled = true;

        windows_move.effect = "squash";
        windows_in.effect = "reveal";
        workspaces = {
          style = "reveal";
          effect = "workspace_wipe";
          curve = "easeout";
          duration_ms = 150;
        };
      };
    };
  };
}
