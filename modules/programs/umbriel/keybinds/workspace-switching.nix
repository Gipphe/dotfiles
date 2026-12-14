{
  den.aspects.programs.umbriel.keys.workspace-switching.homeManager = { lib, ... }: {
    programs.umbriel.settings.keybinds = lib.pipe (lib.range 1 9) [
      (map (
        x:
        let
          ws = toString x;
        in
        {
          "Mod+${ws}" = "workspace-switch --index ${ws}";
          "Mod+Shift+${ws}" = "window-move-to-workspace --index ${ws}";
          "Mod+Ctrl+${ws}" = "column-move-to-workspace --index ${ws}";
        }
      ))
      lib.mergeAttrsList
    ];
  };
}
