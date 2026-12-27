{ config, lib, ... }:

{
  config = lib.mkIf config.profiles.base.enable {
    nix = {
      settings = {
        auto-optimise-store = lib.mkDefault true;
        extra-experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];

        trusted-users = [
          "root"
          "@wheel"
        ];

        substituters = [
          "https://nix-mirror.freetls.fastly.net"
        ];
      };
    };
  };
}
