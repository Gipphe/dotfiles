{ lib, ... }: {
  den.aspects.programs.yazi = {
    settings.default = lib.mkEnableOption "yazi as default file manager";
    homeManager =
      { user }:
      { config, pkgs, ... }:
      let
        file_manager_script = pkgs.writeShellScript "file-manager-script.sh" ''
          ${config.programs.wezterm.package}/bin/wezterm start -- "${config.programs.yazi.package}/bin/yazi"
        '';
      in
      {
        programs.yazi = {
          enable = true;
          shellWrapperName = "y";
        };
        programs.umbriel.settings.keybinds = lib.mkIf user.settings.programs.yazi.default {
          "Mod + E" = "${file_manager_script}";
        };
      };
  };
}
