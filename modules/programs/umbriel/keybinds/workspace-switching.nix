{
  den.aspects.programs.umbriel.keys.workspace-switching.homeManager = { lib, ... }: {
    programs.umbriel.settings = {
      keybinds = lib.pipe (lib.range 1 9) [
        (map (
          x:
          let
            ws = toString x;
          in
          {
            "Mod+${ws}" = "workspace-switch --create ${ws}";
            "Mod+Shift+${ws}" = "window-move-to-workspace --create ${ws}";
            "Mod+Ctrl+${ws}" = "column-move-to-workspace --create ${ws}";
          }
        ))
        lib.mergeAttrsList
      ];
      output = {
        DP-1.workspaces = "global";
        DP-2.workspaces = "global";
        eDP-1.workspaces = "global";
      };
    };
  };
}
