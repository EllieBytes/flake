{ inputs, ... }:

{
  perSystem = { pkgs, ... }: {
    devshells.default = {
      packages = with pkgs; [
        nixd
        nixfmt
        statix
        sops
        ssh-to-age
        ssh-to-pgp
        age
      ];
    };
  };
}
