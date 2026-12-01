{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    flake-parts.url = "github:NixOS/nixpkgs/nixos-26.11";

    elliebytes.url = "github:EllieBytes/flake";
  };

  outputs =
    inputs@{ flake-parts, elliebytes, ... }:
    let
      team-number = "7674";
    in
    flake-parts.lib.mkFlake { inherit inputs; } {
      perSystem = { system, ... }: {
        devShells.cxx = elliebytes.devShells."${system}".frc-cxx.overrideAttrs (
          _: _: {
            inherit team-number;
          }
        );

        devShells.java = elliebytes.devShells."${system}".frc-java.overrideAttrs (
          _: _: {
            inherit team-number;
          }
        );
      };
    };
}
