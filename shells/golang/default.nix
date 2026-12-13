{
  pkgs ? import <nixpkgs> { },
  ...
}:

pkgs.mkShell {
  name = "golang";

  packages = with pkgs; [
    go
    gopls
    golangci-lint
    delve
    gotools
    goreleaser
  ];
}
