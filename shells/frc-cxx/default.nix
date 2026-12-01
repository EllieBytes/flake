{
  pkgs ? import <nixpkgs> { },
  ...
}:

let
  wpilib = (pkgs.callPackage ../../pkgs/wpilib.nix { });
in
(pkgs.buildFHSEnv {
  name = "frc-cxx-env";
  team-number = "7674";

  targetPkgs =
    p: with p; [
      gradle
      jdk17
      git
      cmake
      ninja
      pkg-config

      gdb
      clang-tools

      pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc

      zlib
      libGL
      libGLU
      libX11
      libXcursor
      libXrandr
      libXinerama
      libXi
      libXext
      alsa-lib
      udev
      libusb1
      stdenv.cc.cc.lib
    ];

  shellHook = ''
    export JAVA_HOME="${pkgs.jdk17}"

    export GRADLE_OPTS="-Dorg.gradle.daemon=false" # Cannot afford to run the daemon (I've learned my lesson I'm sorry)."

    export NIX_FRC_WPILIB_HOME="${wpilib}"

    init_statics () {
      cp -v "${./static/.clangd}" .
      cp -v "${./static/build.gradle}" .
      cp -v "${./static/settings.gradle}" .
      cp -v "${./static/.wpilib}" .
    }
  '';

  runScript = "$SHELL";
}).env
