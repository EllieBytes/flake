{ inputs, ... }:

{
  namespace = "nixosModules";
  name = "secrets";

  extraModules = [
    inputs.sops-nix.nixosModules.sops
  ];
}
