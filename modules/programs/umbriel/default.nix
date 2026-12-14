{ den, inputs, ... }: {
  den.aspects.programs.umbriel = {
    includes = [ den.aspects.programs.umbriel.keys._ ];
    homeManager = {
      imports = [ inputs.umbriel.homeModules.default ];
      programs.umbriel = {
        enable = true;
        settings = {
          layout = {
            gap = 5;
            extent_presets = [
              0.333
              0.5
              0.667
            ];
            stacking = { };
            scrolling = {
              default_extent_fraction = 0.5;
              center_on_overview_select = true;
            };
          };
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
        };
      };
    };
    nixos = {
      imports = [ inputs.umbriel.nixosModules.default ];
      programs.umbriel.enable = true;
    };
  };
}
