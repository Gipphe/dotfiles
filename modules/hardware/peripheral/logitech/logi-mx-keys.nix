{
  den.aspects.hardware.peripheral.logitech.logi-mx-keys = {
    homeManager = { config, ... }: {
      programs.umbriel.settings.keybinds = {
        # Logitech MX Keys screenshot hotkey sends SUPER_L+SHIFT_L+S
        "Mod + Shift + S" = "${config.programs.noctalia.package}/bin/noctalia msg screenshot-region";
        "Mod + Shift + Alt + S" =
          "${config.programs.noctalia.package}/bin/noctalia msg screenshot-fullscreen";
      };
    };
    nixos = {
      programs.solaar = {
        enable = true;
        userService.enable = true;
      };
    };
  };
}
