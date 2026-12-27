{ config, ... }:

{
  users.users.ellie = {
    isNormalUser = true;
    extraRoles = [
      "admin"
      "virt"
    ];
  };

  users.users.root.hashedPasswordFile = config.sops.secrets."root_passwords/default".file;
}
