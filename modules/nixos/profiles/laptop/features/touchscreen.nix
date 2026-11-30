{
  config,
  lib,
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
  config = mkIfFeature "touchscreen" {
    services.libinput.enable = true;
  };
}
