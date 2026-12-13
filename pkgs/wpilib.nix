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
  libsm,
  dbus,
  atk,
  cups,
  libdrm,
  gtk3,
  pango,
  cairo,
  libx11,
  libxcomposite,
  libxdamage,
  libxext,
  libxfixes,
  libxrandr,
  libxcb,
  libice,
  fontconfig,
  freetype,
  mesa,
  icu,
  expat,
  alsa-lib,
  autoPatchelfHook,
  xvfb-run,
}:

stdenv.mkDerivation rec {
  pname = "wpilib";
  version = "2026.2.1";
  year = lib.versions.major version;

  src = fetchurl {
    url = "https://packages.wpilib.workers.dev/installer/v${version}/Linux/WPILib_Linux-${version}.tar.gz";
    hash = "sha256-w2WRvgtdG3UzVlQ+Dmcq+dkTNfsmtf/LoxzwWvgpxlY=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    patchelf
    icu
    xvfb-run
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
    libice
    libsm
    cups
    libdrm
    gtk3
    pango
    cairo
    libx11
    libxcomposite
    libxdamage
    libxext
    libxfixes
    libxrandr
    libxcb
    fontconfig
    freetype
    mesa
    expat
    icu
    alsa-lib
  ];

  dontAutoPatchelf = true;

  #unpackPhase = ''
  #  tar -xzf $src
  #  cd WPILib_Linux-${version}
  #'';

  patchPhase = ''
    patchelf \
          --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
          --set-rpath "${lib.makeLibraryPath buildInputs}" \
          ./WPILibInstaller
  '';

  buildPhase = ''
    export HOME="$TMPDIR"
    export FONTCONFIG_FILE="${fontconfig.out}/etc/fonts/fonts.conf"
    export LD_LIBRARY_PATH="${lib.makeLibraryPath buildInputs}"

    xvfb-run -a ./WPILibInstaller --cli --install-dir "$out" --no-vscode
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
