{
  outputs,
  lib,
  name,
  ...
}:

{
  name = lib.mkOverride 75 "container-${name}";

  extraModules = [
    outputs.nixosModules.default
    outputs.nixosModules.secrets

    ({ lib, ... }: {
      profiles.base.enable = lib.mkForce false;
      profiles.container.enable = true;
    })
  ];
}
