{
  pkgs ? import <nixpkgs> { },
  ...
}:

let
  unstable = import (fetchTarball "https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz") { };
in
(pkgs.buildFHSEnv {
  name = "tizen-env";
  targetPkgs =
    p: with p; [
      zlib
      ncurses5
      openssl
      libxml2
      libpng12
      libusb1
      jdk17
      gnumake
      file
      which
      curl
      wget
      unzip
      xorg.libXext
      gtk2
      gtk2-x11
      glib
      xorg.libX11
      xorg.libXtst
      xorg.libXrender
      unstable.apps2samsung
      bzip2
      zlib
      (pkgs.runCommand "libbz2-compat" { } ''
        mkdir -p $out/lib
        ln -s ${pkgs.bzip2.out}/lib/libbz2.so.1 $out/lib/libbz2.so.1.0
      '')
    ];

  runScript = "$SHELL";
}).env
