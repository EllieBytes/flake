{
  config,
  ...
}:

{
  imports = [
    ./disk.nix
    ./hardware.nix
    ./secrets.nix
    ./hardware.nix
    ./users.nix
  ];

  nixpkgs.config.allowUnfree = true;

  profiles.base.enable = true;
  profiles.base.bootmode = "legacy";

  profiles.desktop = {
    gaming.enable = false;
    backend = "cosmic";
  };

  profiles.laptop = {
    enable = true;

    features = [
      "fingerprint"
      "smartcard"
      "touchscreen"
      "wwan"
    ];
  };

  elliebytes = {
    compat.ios.enable = true;
    net.i2p.enable = true;
    net.i2p.mode = "client";

    net.tailscale.enable = true;
    net.tailscale.mode = "client";
    net.tailscale.keyFile = config.sops.secrets."tskeys/auth-default".path;
  };

  system.stateVersion = "26.11";

  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
}
