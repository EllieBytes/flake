{
  pkgs ? import <nixpkgs> { },
  ...
}:

pkgs.mkShell {
  packages = with pkgs; [
    openjdk21
    gradle
    gradle-completion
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
      xorg.libX11
      xorg.libXext
      xorg.libXcursor
      xorg.libXrandr
      xorg.libXxf86vm
      wayland
      libxkbcommon
    ]
  );

  shellHook = ''
    export JAVA_HOME="${pkgs.openjdk21}"
  '';
}
