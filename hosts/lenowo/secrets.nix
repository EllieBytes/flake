{
  config,
  ...
}:

let
  inherit (config.elliebytes.secrets) secretsPath;
in
{
  elliebytes.secrets = {
    enable = true;
    extraSshKeyPaths = [
      "/etc/ssh/ellie.ed25519"
    ];
  };

  sops.secrets = {
    "tskeys/auth-default" = {
      sopsFile = "${secretsPath}/tailscale.yaml";
    };

    "root_passwords/default" = {
      sopsFile = "${secretsPath}/global.yaml";
    };
  };
}
