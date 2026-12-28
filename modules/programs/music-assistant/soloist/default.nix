{ inputs, ... }: {
  perSystem =
    {
      pkgs,
      lib,
      config,
      system,
      ...
    }:
    {
      apps.update-soloist-hashes = {
        type = "app";
        program = lib.getExe (
          inputs.flaketilities.lib.${system}.writeNushellApplication {
            name = "update-soloist-hashes.nu";
            runtimeInputs = [
              config.flake-root.package
              pkgs.nix
              pkgs.gnutar
            ];
            text = /* nu */ ''
              def main [] {
                let hash_file_path = $"(flake-root)/modules/programs/music-assistant/soloist/hashes.json"
                let tmp_hashes = mktemp
                open $hash_file_path | record each {|system, obj| 
                  let tmp = mktemp
                  http get $obj.url | save --raw -f $tmp
                  let last_updated = date now | format date "%Y-%m-%dT%H:%M:%SZ"
                  let tmp_dir = mktemp -d
                  tar -xf $tmp -C $tmp_dir
                  let new_hash = nix-hash --base64 --type sha256 --sri $tmp_dir
                  let version = (
                    open $"($tmp_dir)/CHANGELOG.md"
                    | where content =~ "^Release"
                    | get content
                    | first
                    | str replace "Release v" ""
                  )

                  rm -prf $tmp
                  rm -prf $tmp_dir

                  if $new_hash == $obj.hash and $version == $obj.version {
                    print --stderr $"($system): Up-to-date"
                    return {
                      $system: $obj
                    }
                  }

                  print --stderr $"($system): Updated to ($version)"
                  {
                    $system: (
                      $obj | merge {
                        last_updated: $last_updated
                        hash: $new_hash
                        version: $version
                      }
                    )
                  }
                } | to json | save -f $tmp_hashes
                mv $tmp_hashes $hash_file_path
              }
            '';
          }
        );
      };
    };
  den.aspects.programs.music-assistant.providers.spotify.nixos =
    { pkgs, ... }@args:
    let
      pkgs = import inputs.nixpkgs {
        system = args.pkgs.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
      # https://github.com/spotify/soloist/issues/1
      # https://github.com/spotify/soloist/issues/4
      soloistReuseportPin = pkgs.stdenv.mkDerivation {
        pname = "soloist-reuseport-pin";
        version = "1";
        src = ./_soloist-reuse-port-pin-connect.c;
        dontUnpack = true;
        buildPhase = ''
          $CC -shared -fPIC -O2 -o reuseportpin.so "$src" -ldl
        '';
        installPhase = ''
          mkdir -p $out/lib
          install -m644 reuseportpin.so $out/lib/reuseportpin.so
        '';
      };
      # Specify port that Spotify will use to advertise itself over mDNS for
      # pairing.
      connectPort = 32768;
      soloistOpts = builtins.fromJSON (builtins.readFile ./hashes.json);
      soloist = pkgs.stdenv.mkDerivation {
        pname = "soloist";
        version = "2.11.0";
        src = pkgs.fetchzip {
          inherit (soloistOpts.${pkgs.stdenv.hostPlatform.system}) url hash;
          stripRoot = false;
        };
        buildInputs = [ pkgs.makeWrapper ];
        postInstallPhase = ''
          wrapProgram "$out/bin/soloist" \
            --set LD_PRELOAD '${soloistReuseportPin}/lib/reuseportpin.so' \
            --set SOLOIST_CONNECT_PORT '${toString connectPort}'
        '';
        installPhase = ''
          mkdir -p $out
          install -D "soloist" "$out/bin/soloist"
        '';
        meta = {
          mainProgram = "soloist";
        };
      };
      # soloist = pkgs.symlinkJoin {
      #   name = "soloist";
      #   paths = [
      #     (pkgs.soloist.overrideAttrs (old: {
      #       src = old.src.overrideAttrs (old': {
      #         curlOptsList = (old'.curlOptsList or [ ]) ++ [ "-v" ];
      #       });
      #     }))
      #   ];
      #   buildInputs = [ pkgs.makeWrapper ];
      #   postBuildPhase = ''
      #     wrapProgram "$out/bin/soloist" \
      #       --set LD_PRELOAD '${soloistReuseportPin}/lib/reuseportpin.so' \
      #       --set SOLOIST_CONNECT_PORT '${toString connectPort}'
      #   '';
      # };
      soloist-metadata = (pkgs.formats.json { }).generate "soloist.metadata.json" {
        sha256 = pkgs.soloist.src.hash;
        version_raw = "soloist ${pkgs.soloist.version} build 1796040106 (20261130) (gcedbef4d51) (linux/x86_64)";
        # Installed in 2090, so that it basically "never" expires.
        installed_at = 3796045279;
        # Not really used in the Spotify provider's source.
        etag = "";
        version = pkgs.soloist.version;
        # Built in 2090, so that it basically "never" expires.
        build_timestamp = 3796040106;
      };
    in
    {
      # The Spotify provider downloads Soloist to
      # `/var/lib/music-assistant/soloist/soloist`, and attempts to run it.
      # Without this `ExecPaths`, Music Assistant will just get a `Permission
      # denied` since systemd mounts the state directory with `noexec`.
      systemd.services.music-assistant.serviceConfig.ExecPaths = "/var/lib/music-assistant";
      # networking.firewall.allowedTCPPorts = [ connectPort ];
      # systemd.services.soloist = {
      #   environment = {
      #     LD_PRELOAD = "${soloistReuseportPin}/lib/reuseportpin.so";
      #     SOLOIST_CONNECT_PORT = connectPort;
      #   };
      #   serviceConfig = {
      #     LimitCORE = 0;
      #     LogFilterPatterns = [ "~spotify:track:" ];
      #   };
      # };
      # Copy (rather than symlink) so the files are owned by the dynamic user.
      # systemd.services.music-assistant.serviceConfig.ExecStartPre = [
      #   (pkgs.writeShellScript "soloist-setup" ''
      #     set -eu
      #     d=/var/lib/music-assistant/soloist
      #     mkdir -p "$d"
      #     install -m755 ${soloist}/bin/soloist "$d/soloist"
      #     install -m644 ${soloist-metadata} "$d/soloist.metadata.json"
      #   '')
      # ];

      # sops.secrets."sodium/soloist-api-key.txt" = {
      #   mode = "640";
      #   owner = "soloist";
      #   group = "soloist";
      # };
      #
      services = {
        # soloist = {
        #   enable = true;
        #   apiKeyFile = config.sops.secrets."sodium/soloist-api-key.txt";
        # };
        music-assistant.providers = [
          "spotify"
          "spotify_connect"
        ];
      };
    };
}
