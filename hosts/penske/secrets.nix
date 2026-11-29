{ config, ... }:

let
  inherit (config.elliebytes.secrets) secretsPath;
in
{
  sops.secrets = {
    "tskeys/auth-default".sopsFile = "${secretsPath}/tailscale.yaml";
    "user_passwords/ellie".sopsFile = "${secretsPath}/global.yaml";
  };
}
