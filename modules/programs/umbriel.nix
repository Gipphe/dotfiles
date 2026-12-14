{ inputs, ... }: {
  den.aspects.programs.umbriel = {
    homeManager = {
      imports = [ inputs.umbriel.homeModules.default ];
      programs.umbriel = {
        enable = true;
        settings = {
          layout.gap = 5;
          input.keyboard.layout = "no";
        };
      };
    };
    nixos = {
      imports = [ inputs.umbriel.nixosModules.default ];
    };
  };
}
