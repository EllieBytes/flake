{
  pkgs ? import <nixpkgs> { },
  lib,
  ...
}:

pkgs.mkShell {
  name = "frc-java";

  packages = with pkgs; [
    jdk17
    gradle
  ];

  GRADLE_OPTS = builtins.concatStringsSep "" [
    "-Dorg.gradle.java.installations.auto-download=false"
    "-Dorg.gradle.java.installations.fromEnv=JAVA_HOME"
  ];

  LD_LIBRARY_PATH = lib.makeLibraryPath (
    with pkgs;
    [
      ncurses
      stdenv.cc.cc.lib
    ]
  );

  shellHoook = ''
    export JAVA_HOME="${pkgs.jdk17.home}"
  '';
}
