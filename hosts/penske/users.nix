{ config, ... }:

{
  users.users.ellie = {
    isNormalUser = true;
    extraRoles = [
      "admin"
    ];

    hashedPasswordFile = config.sops.secrets."user_passwords/ellie".path;
  };
}
