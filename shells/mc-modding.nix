{
  pkgs ? import <nixpkgs> { },
  ...
}:

pkgs.mkShell {
  packages = with pkgs; [
    openjdk21
    gradle
    gradle-completion
    git
  ];

  LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath (
    with pkgs;
    [
      libglvnd
      mesa
      glfw
      openal
      libpulseaudio
      pipewire
      udev
      libX11
      libXext
      libXcursor
      libXrandr
      libXxf86vm
      wayland
      libxkbcommon
    ]
  );

  shellHook = ''
    export JAVA_HOME="${pkgs.openjdk21}"

    gen-neoforge-mod () {
      WD=$(pwd)
      P="./.tmp-$(date +%s)"

      if [ -d "$P" ]; then
        rm -fr "$P"
      fi

      mkdir $P

      cd $P

      git clone --depth=1 https://github.com/neoforged/mod-generator.git
      cd mod-generator

      nix-shell -p nodejs --run "npm install && npm run run $@"

      rm -fr "$P"
      cd $WD
    }
  '';
}
