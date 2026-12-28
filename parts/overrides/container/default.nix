{ lib, ... }:

{
  burrow.builders.container = {
    searchPaths.containers = "containers";

    settingsModules = [];

    modules = [
      ./modules
    ];

    buildFunctions.default = { meta, path, ... }: {
      containers = lib.genAttrs meta.systems (system: {
        "${meta.name}" = {
          modules = "${path}/configuration.nix";
        };
      });
    };
  };
}
