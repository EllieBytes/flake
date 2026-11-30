{ lib, ... }:

let
  inherit (lib) mkOption types;
  inherit (types) enum listOf;
in
{
  imports = [
    ./fingerprint.nix
    ./smartcard.nix
    ./touchscreen.nix
    ./wwan.nix
  ];

  options.profiles.desktop = {
    features = mkOption {
      type = listOf (enum [
        "fingerprint"
        "smartcard"
        "touchscreen"
        "wwan"
      ]);

      default = [ ];

      description = ''
        Features this laptop has, incrementally added as needed.
      '';
    };
  };
}
