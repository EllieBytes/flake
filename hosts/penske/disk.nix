{ pkgs, ... }:

{
  boot.growPartition = true;

  disko.devices.disk.main = {
    type = "disk";
    device = "/dev/mmcblk0";
    imageName = "penske-sdimg";
    imageSize = "32G";

    postCreateHook = ''
      dd if=${pkgs.ubootOrangePi5Plus}/idbloader.img of=$device seek=64 conv=fsync,notrunc
      dd if=${pkgs.ubootOrangePi5Plus}/u-boot.itb of=$device seek=16384 conv=fsync,notrunc
    '';

    content = {
      type = "gpt";
      partitions = {
        ESP = {
          priority = 1;
          name = "ESP";
          start = "16M";
          size = "512M";
          type = "EF00";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = [ "umask=0077" ];
          };
        };

        # I do have a UPS, just no way for the machine to tell its running off of it. Doing this just in case.
        root = {
          size = "100%";
          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
            mountOptions = [
              "defaults"
            ];
          };
        };
      };
    };
  };
}
