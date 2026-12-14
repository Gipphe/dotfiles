# Runelite has some issues with scaling, but setting the following property
# in the currently selected profile under
# ~/.local/share/bold-launcher/.runelite/profiles2 helps:
#
# runelite.clientBounds=0\:37\:1920\:1043\:c
#
# This ensures that the Runelite client itself stretches and scales to the
# window, while keeping the game window within the same rendered pixel size.
# This does however mean that resizing the Runelite client causes the game
# window to stretch, and also causes mouse clicks to become misaligned, but
# that is the price to pay for a game window that scales to the monitor
# resolution.
{
  den.aspects.gaming.runelite = {
    homeManager =
      {
        config,
        pkgs,
        lib,
        ...
      }:
      let
        cfg = config.gipphe.gaming.runelite;
        pkg = pkgs.runelite;
      in
      {
        options.gipphe.gaming.runelite.package = lib.mkPackageOption pkgs "runelite" { } // {
          default = pkgs.symlinkJoin {
            inherit (pkg) name version;
            paths = [ pkg ];
            buildInputs = [ pkgs.makeWrapper ];
            postBuild = ''
              wrapProgram $out/bin/runelite \
                --set _JAVA_AWT_WM_NONREPARENTING 1
            '';
          };
        };
        config = {
          home = {
            packages = [ cfg.package ];
          };
          programs.umbriel.settings.window_rule = [
            {
              match.is_floating = true;
              match.app_id = "^net-runelite-client-RuneLite$";
              match.title = "^(win\\d+)$";
              default_focused = false;
              focus_on_activate = false;
            }
          ];
        };
      };
  };
}
