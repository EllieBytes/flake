{
  config,
  burrow,
  lib,
  inputs,
  ...
}:

{
  burrow.builders.devshell = {
    searchPaths.shells = "shells";
    discoveryFunction = burrow.lib.discoverHybrid;

    settingsModules = [
      ({ lib, ... }: {
        options.passInputs = lib.mkOption {
          type = lib.types.bool;
          default = true;
          example = false;
          description = ''
            Whether to pass flake inputs into the shell file.
          '';
        };
      })
    ];

    modules = [
      (
        {
          name,
          lib,
          ...
        }:
        let
          inherit (lib) mkOption types;
          inherit (types) listOf lazyAttrsOf;
        in
        {
          options = {
            name = mkOption {
              type = types.str;
              default = name;
              example = "my-shell";
              description = ''
                Name of this devshell.
              '';
            };

            systems = mkOption {
              type = listOf types.str;
              default = [ ];
              description = ''
                Systems to build for.
              '';
            };

            specialArgs = mkOption {
              type = lazyAttrsOf types.unspecified;
              default = { };
              description = ''
                Extra arguments to pass to the devshell.
              '';
            };
          };
        }
      )
    ];

    buildFunctions.default = { meta, path, ... }: {
      devShells = lib.genAttrs meta.systems (system: {
        "${meta.name}" =
          let
            builtArgs =
              (if config.burrow.builders.devshell.settings.passInputs then { inherit inputs; } else { })
              // {
                pkgs = config.flake.burrow.pkgs.${system};
              }
              // meta.specialArgs;
          in
          import path builtArgs;
      });
    };
  };
}
