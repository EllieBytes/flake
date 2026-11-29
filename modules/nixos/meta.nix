{ inputs, outputs, ... }:

{
  namespace = "nixosModules";

  extraModules = [
    inputs.lanzaboote.nixosModules.default
    inputs.nix-mineral.nixosModules.nix-mineral
    outputs.nixosModules.secrets
  ];
}
