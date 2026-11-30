{
  config,
  lib,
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
  config = mkIfFeature "touchscreen" {
    services.libinput.enable = true;
  };
}
