{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) mkIf;

  # So that I may copy paste
  cfg = config.profiles.laptop;
  isFeature = f: builtins.elem f cfg.features;
  mkIfFeature =
    feat:
    mkIf (
      builtins.all (x: x) [
        cfg.enable
        (isFeature feat)
      ]
    );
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
