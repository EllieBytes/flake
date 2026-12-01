{ pkgs, ... }:

{
  boot.growPartition = true;

  sdImage = {
    compressImage = false;
    firmwarePartitionOffset = 16;
    postBuildCommands = ''
      dd if="${pkgs.ubootOrangePi5Plus}/idbloader.img" of="$img" seek=64 conv=notrunc
      dd if="${pkgs.ubootOrangePi5Plus}/u-boot.itb" of="$img" seek=16384 conv=notrunc
    '';
  };

  /*
    disko.devices.disk.main = {
      type = "disk";
      device = "/dev/mmcblk0";
      imageName = "penske-sdimg";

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
  */
}
