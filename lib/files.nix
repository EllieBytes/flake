{ lib, ... }:

let
  inherit (builtins)
    attrNames
    elem
    readDir
    match
    ;

  inherit (lib) filterAttrs;

  defaultIgnoreFiles = [
    "default.nix"
    "meta.nix"
    "flake.nix"
  ];
in
rec {
  isNix = name: (match "^.*\\.nix$" name) != null;

  namesToPath = dir: map (name: dir + "/${name}");

  scanPath = scanPathExcept defaultIgnoreFiles;

  scanPathExcept =
    except: dir:
    (namesToPath dir) (
      attrNames (
        filterAttrs (name: kind: (!(elem name except) && (isNix name)) || kind == "directory") (readDir dir)
      )
    );
}
