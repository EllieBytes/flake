{ config, modulesPath, ... }:

{
  imports = [
    ./disk.nix
    ./hardware.nix
    ./secrets.nix
    ./users.nix
    "${modulesPath}/installer/sd-card/sd-image-aarch64.nix"
  ];

  elliebytes = {
    secrets.enable = true;

    net.tailscale.enable = true;
    net.tailscale.mode = "exit-node";
    net.tailscale.keyFile = config.sops.secrets."tskeys/auth-default".path;
  };

  profiles.server = {
    enable = true;
    enableAutoUpgrades = true;
  };

  system.stateVersion = "26.11";
}
