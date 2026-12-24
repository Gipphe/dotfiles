{
  den.aspects.programs.qalculate.homeManager = { pkgs, ... }: {
    home.packages = [ pkgs.qalculate-qt ];
    programs.umbriel.settings.window_rule = [
      {
        match.app_id = "io.github.Qalculate.qalculate-qt";
        default_floating = true;
        default_floating_size = {
          width = 0.5;
          height = 0.8;
        };
        default_position = {
          x = 0;
          y = 0;
          anchor = "center";
        };
      }
    ];
  };
}
