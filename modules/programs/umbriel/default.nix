{ den, inputs, ... }: {
  den.aspects.programs.umbriel = {
    includes = [ den.aspects.programs.umbriel.keys._ ];
    homeManager = {
      imports = [ inputs.umbriel.homeModules.default ];
      programs.umbriel = {
        enable = true;
        settings = {
          general = {
            show_cheatsheet = false;
          };
          layout = {
            gap = 2;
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
            struts = {
              left = 0;
              right = 0;
              top = 0;
              bottom = 0;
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
