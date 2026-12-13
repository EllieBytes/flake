{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    elliebytes.url = "github:EllieBytes/flake";
  };

  outputs =
    inputs@{ flake-parts, elliebytes, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      perSystem = { pkgs, system, ... }: {
        devShells.default = pkgs.mkShell {
          name = "golang-env";

          inputsFrom = [
            elliebytes.devShells."${system}".golang
          ];

          packages = with pkgs; [ ];
        };
      };
    };
}
