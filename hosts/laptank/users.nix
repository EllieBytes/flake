{ config, ... }:

{
  users.users.ellie = {
    isNormalUser = true;
    extraRoles = [
      "admin"
      "virt"
    ];

    hashedPasswordFile = config.sops.secrets."user_passwords/ellie".path;
  };
}
