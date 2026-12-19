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
    jq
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

  shellHook = ''
    export JAVA_HOME="${pkgs.jdk17.home}"

    frc-init () {
      TEAM="''${1:-7674}"
      nix flake init --refresh -t github:EllieBytes/flake#frc
      jq ".teamNumber = $TEAM" .wpilib/wpilib_preferences.json > .wpilib/wpilib_preferences.json
    }

    frc-deploy () {
      ./gradlew deploy
    }

    frc-build () {
      ./gradlew build
    }
  '';
}
