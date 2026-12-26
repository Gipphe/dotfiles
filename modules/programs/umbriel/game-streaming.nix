{
  den.aspects.programs.umbriel = {
    nixos =
      {
        pkgs,
        config,
        lib,
        ...
      }:
      let
        script = pkgs.writeNushellApplication {
          name = "game-stream-script";
          runtimeInputs = [ config.programs.umbriel.package ];
          text = /* nu */ ''
            let name = "sunshine"

            def main [ mode: string ]: nothing -> nothing {
              match $mode {
                "create" => {
                  ^umbriel output-destrou $name | complete
                  ^umbriel output-create $name $"($env | get --optional SUNSHINE_CLIENT_WIDTH | default '1920')@($env | get --optional SUNSHINE_CLIENT_FPS | default '60')" | ignore --stdout
                }

                "remove" => {
                  # Give windows that the app's undo command is closing up to 5
                  # seconds to go away, so they do not flash onto a physical
                  # monitor
                  for i in (seq 1 25) {
                    umbriel windows --json | from json | where ($it.workspace | str starts-with $"($name):") | length | if $in <= 0 {
                      break
                    }
                    sleep 0.2sec
                  }

                  # Move what is left to the focused workspace of another output,
                  # so it does not return to the next session's output (see
                  # below).
                  let target = (
                    umbriel workspaces --json
                    | from json
                    | where ($it.output != $name and $it.active and $it.focused)
                    | first
                    | $"($in.name)/($in.output)"
                  )
                  if $target != null and $target != "" {
                    for id in (umbriel windows --json | from json | where ($it.workspace | str starts-with $"($name):") | each { $in.id }) {
                      umbriel msg window-focus $id
                      umbriel msg window-move-to-workspace-silent $target
                    }
                    umbriel output-destroy $name | complete
                  }
                }
              }
            }
          '';
        };
      in
      {
        services.sunshine.applications.apps = [
          {
            name = "Virtual output";
            prep-cmd = [
              {
                do = "${lib.getExe script} create";
                undo = "${lib.getExe script} destroy";
              }
            ];
          }
        ];
      };
    homeManager.programs.umbriel.settings.window_rule = [
      {
        default_output = "sunshine";
      }
      {
        match.app_id = "^steam$";
        match.title = "[Bb]ig [Pp]icture";
        default_output = "sunshine";
        default_fullscreen = true;
      }
    ];
  };
}
