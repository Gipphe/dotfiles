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
        };
      };
    };
    nixos = {
      imports = [ inputs.umbriel.nixosModules.default ];
      programs.umbriel.enable = true;
    };
  };
}
