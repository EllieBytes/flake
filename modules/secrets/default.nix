{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) mkIf mkEnableOption;
in
{
  options.elliebytes.secrets = {
    enable = mkEnableOption "Secret management";
  };

  config = mkIf config.elliebytes.secrets.enable {
    sops = {
      defaultSopsFile = ../../secrets/global.yaml;
      age.sshKeyPaths = [
        "/etc/ssh/ssh_host_ed25519_key"
        "/elliebytes-bsk.ed25519"
      ];
    };
  };
}
