{ den, inputs, ... }:
{
  den.aspects.programs.noctalia = {
    includes = [ den.aspects.programs.noctalia.plugins._ ];
    homeManager =
      { user }:
      {
        lib,
        config,
        pkgs,
        ...
      }:
      let
        ipc = "${lib.getExe' config.programs.noctalia.package "noctalia"} msg";
        wallpaperDir = "Pictures/wallpapers";
        noctalia-copy-gui-settings = pkgs.callPackage ./_scripts/noctalia-copy-gui-settings.nix {
          noctalia = config.programs.noctalia.package;
        };
        noctalia-diff-settings = pkgs.callPackage ./_scripts/noctalia-diff-settings.nix {
          noctalia = config.programs.noctalia.package;
          # TODO: Remove once json-diff builds on nixos-unstable again.
          # See https://github.com/NixOS/nixpkgs/pull/608554
          json-diff = inputs.nixpkgs-raspberrypi.legacyPackages.${pkgs.stdenv.hostPlatform.system}.json-diff;
        };
      in
      {
        imports = [ inputs.noctalia.homeModules.default ];
        programs.noctalia = {
          enable = true;
          systemd.enable = true;
          package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
          settings = lib.mkMerge [
            {
              shell.avatar_path = lib.mkForce ../../../assets/profile.png;
              wallpaper.directory = lib.mkForce "${user.homeDirectory}/${wallpaperDir}";
            }
            (import ./_settings.nix)
          ];
        };
        gipphe.programs.gipphe.commands.noctalia.settings = {
          copy.doc = "Copy settings from GUI to repo";
          copy.cmd = lib.getExe noctalia-copy-gui-settings;
          diff.doc = "Diff GUI settings from settings in repo";
          diff.cmd = lib.getExe noctalia-diff-settings;
        };
        programs.umbriel.settings.keybinds = {
          "Mod+Space" = "spawn ${ipc} panel-toggle launcher";
          "Mod+C" = "spawn ${ipc} panel-toggle clipboard";
        };
      };
    nixos = { lib, ... }: {
      networking.networkmanager.enable = true;
      hardware.bluetooth.enable = true;
      services = {
        auto-cpufreq.enable = lib.mkForce false;
        power-profiles-daemon.enable = true;
        upower.enable = true;
      };
      nix.settings = {
        trusted-substituters = [ "https://noctalia.cachix.org" ];
        trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        ];
      };
    };
  };
}
