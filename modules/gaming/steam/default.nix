{ den, ... }: {
  den.aspects.gaming.steam = {
    includes = [
      den.aspects.gaming.gamescope
      (den.batteries.unfree [
        "steam-unwrapped"
        "steam-with-millennium"
      ])
    ];
    homeManager = { pkgs, ... }: {
      programs.umbriel.settings.window_rule = [
        {
          match.title = "Friends List";
          match.app_id = "^steam$";
          default_floating = true;
        }
        {
          match.app_id = "^steam_app_.+$";
          default_maximize = true;
        }
      ];
      xdg.configFile."autostart/steam.desktop".source = "${
        pkgs.callPackage ./_autostart.nix { }
      }/share/applications/steam-autostart.desktop";
    };

    nixos =
      { pkgs, ... }:
      let
        pkg = pkgs.steamWithMillennium.override {
          extraArgs = "-system-composer";
        };
      in
      {
        environment.variables = {
          # Workaround for controller detection issues
          PROTON_PREFER_SDL = "1";
          # Enable per-game shader cache, similar to Steam's "Shader Pre-Caching".
          PROTON_LOCAL_SHADER_CACHE = "1";
          # Enable native Wayland support.
          PROTON_ENABLE_WAYLAND = "1";
          # Disable window manager decorations. # Fixes: Borderless fullscreen
          # issues, mouse clicking through windows
          PROTON_NO_WM_DECORATION = "1";
        };
        programs.steam = {
          enable = true;
          package = pkg;
          protontricks.enable = true;
          gamescopeSession.enable = true;
          extraCompatPackages = [
            pkgs.proton-ge-bin
          ];
        };
      };
  };
}
