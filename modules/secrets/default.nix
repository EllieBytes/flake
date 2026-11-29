{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib)
    mkIf
    mkEnableOption
    mkOption
    types
    unique
    concatLists
    ;

  inherit (types) listOf;
in
{
  options.elliebytes.secrets = {
    enable = mkEnableOption "Secret management";

    extraSshKeyPaths = mkOption {
      type = listOf types.path;
      default = [ ];
    };

    secretsPath = mkOption {
      type = types.path;
      default = ../../secrets;
    };
  };

  config = mkIf config.elliebytes.secrets.enable {
    environment.systemPackages = with pkgs; [
      gnupg
      pinentry-curses
      age
      ssh-to-age
      ssh-to-pgp
      sops
    ];

    sops = {
      defaultSopsFile = "${config.elliebytes.secrets.secretsPath}/global.yaml";
      age.sshKeyPaths = unique (concatLists [
        [
          "/etc/ssh/ssh_host_ed25519_key"
          "/elliebytes-bsk.ed25519"
        ]

        config.elliebytes.secrets.extraSshKeyPaths
      ]);
    };
  };
}
