{ config, lib, ... }:

{
  imports = [
    ./base
    ./desktop
    ./server
    ./laptop
    ./container
  ];

  profiles.base.enable = lib.mkDefault true;
}
