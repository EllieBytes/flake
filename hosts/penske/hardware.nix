{ pkgs, lib, ... }:

{
  profiles.base.bootmode = "other";

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;

    supportedFilesystems.zfs = lib.mkForce false;

    loader = {
      grub.enable = lib.mkForce false;
      generic-extlinux-compatible = {
        enable = lib.mkForce true;
        configurationLimit = 5;
      };
    };

    kernelParams = [
      "rootwait"
      "earlycon"
      "consoleblank=0"
      "console=ttyS2,1500000"
      "console=tty1"
    ];
  };

  hardware.deviceTree = {
    enable = true;
    name = "rockchip/rk3588-orangepi-5-plus.dtb";
  };

  hardware.enableRedistributableFirmware = true;

  nixpkgs.hostPlatform.system = "aarch64-linux";
}
