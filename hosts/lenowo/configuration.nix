{ config, ... }:

{
  imports = [
    ./users.nix
    ./disk.nix
    ./hardware.nix
    ./secrets.nix
  ];

  nixpkgs.config.allowUnfree = true;

  profiles.base.enable = true;
  profiles.base.bootmode = "lanzaboote";

  profiles.desktop = {
    enable = true;
    gaming.enable = true;
    backend = "cosmic";
  };

  profiles.laptop.enable = true;

  elliebytes = {

    compat.ios.enable = true;
    net.i2p.enable = true;
    net.i2p.mode = "client";

    net.tailscale.enable = true;
    net.tailscale.mode = "client";
    net.tailscale.keyFile = config.sops.secrets."tskeys/auth-default".path;
  };

  system.stateVersion = "26.05";

  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
}
