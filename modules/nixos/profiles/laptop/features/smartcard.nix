{
  config,
  lib,
  pkgs,
  ...
}:

let

  inherit (lib) mkIf;
  inherit (lib.elliebytes) satisfied enumInList;
  # So that I may copy paste
  cfg = config.profiles.laptop;
  isFeature = enumInList cfg.features;
  mkIfFeature =
    feat:
    mkIf (satisfied [
      cfg.enable
      (isFeature feat)
    ]);
in
{
  config = mkIfFeature "smartcard" {
    services.pcscd = {
      enable = true;
      plugins = [
        pkgs.ccid
        pkgs.acsccid
      ];
    };

    hardware.gpgSmartcards.enable = lib.mkDefault true;

    environment.systemPackages = [
      pkgs.pcsc-tools
    ];
  };
}
