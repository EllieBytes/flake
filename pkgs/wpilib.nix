{
  lib,
  stdenv,
  fetchurl,
  patchelf,
  zlib,
  openssl,
  glib,
  nss,
  nspr,
  dbus,
  atk,
  cups,
  libdrm,
  gtk3,
  pango,
  cairo,
  xorg,
  mesa,
  expat,
  alsa-lib,
  autoPatchelfHook,
}:

stdenv.mkDerivation rec {
  pname = "wpilib";
  version = "2026.2.1";
  year = lib.versions.major version;

  src = fetchurl {
    url = "https://packages.wpilib.workers.dev/installer/v${version}/Linux/WPILib_Linux-${version}.tar.gz";
    hash = lib.fakeHash;
  };

  nativeBuildInputs = [
    autoPatchelfHook
    patchelf
  ];

  buildInputs = [
    stdenv.cc.cc.lib
    zlib
    openssl
    glib
    nss
    nspr
    dbus
    atk
    cups
    libdrm
    gtk3
    pango
    cairo
    xorg.libX11
    xorg.libXcomposite
    xorg.libXdamage
    xorg.libXext
    xorg.libXfixes
    xorg.libXrandr
    xorg.libxcb
    mesa
    expat
    alsa-lib
  ];

  dontAutoPatchelf = true;

  unpackPhase = ''
    tar -xzf $src
    cd WPILib_Linux-${version}
  '';

  buildPhase = ''
    patchelf \
      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      --set-rpath "${lib.makeLibraryPath buildInputs}" \
      ./WPILibInstaller

    export HOME="$TMPDIR"
    ./WPILibInstaller --cli --install-dir "$out" --no-vscode
  '';

  installPhase = ''
    rm -f "$out/installUtils"
    autoPatchelf "$out"
  '';

  meta = with lib; {
    description = "WPILib Robotics libraries and utilities";
    homepage = "https://wpilib.org";
    license = licenses.bsd3;
    platforms = [ "x86_64-linux" ];
  };
}
