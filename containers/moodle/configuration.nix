{ config, ... }:

{
  profiles.container.enable = true;
  elliebytes.secrets.enable = true;

  sops.secrets."keys/postgres".sopsFile = ./secrets.yaml;
  sops.secrets."keys/moodle_admin".sopsFile = ./secrets.yaml;

  services.moodle = {
    enable = true;
    initialPassword = "1";
    database.createLocally = true;
    database.type = "pgsql";
    database.passwordFile = config.sops.secrets."keys/postgres".path;
    extraConfig = "./config.php";
  };
}
