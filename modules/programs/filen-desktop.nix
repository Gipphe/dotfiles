{
  den.aspects.programs.filen-desktop.homeManager =
    { pkgs, ... }:
    let
      filenPkg = pkgs.filen-desktop;
      pkg = pkgs.symlinkJoin {
        inherit (filenPkg) name pname version;
        paths = [
          filenPkg
          (pkgs.linkFarm "filen-icon" {
            "share/pixmaps/filen-desktop.png" =
              "${filenPkg}/share/icons/hicolor/128x128/apps/filen-desktop.png";
          })
        ];
      };
      autostart = pkgs.writeShellScript "filen-autostart" ''
        sleep 60s && ${pkg}/bin/filen-desktop
      '';
    in
    {
      home.packages = [ pkg ];
      programs.umbriel.settings.general.autostart = [ autostart ];
    };
}
