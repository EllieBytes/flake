{
  pkgs ? import <nixpkgs> { },
  ...
}:

pkgs.mkShellNoCC {
  packages = with pkgs; [
    nix
    nixd
    nixfmt
    statix
  ];
}
