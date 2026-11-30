{
  disko.devices.disk = {
    main = {
      name = "main";
      type = "disk";
      device = "/dev/sda";
      content = {
        type = "table";
        format = "msdos";
        partitions = [
          {
            name = "boot";
            start = "2M";
            end = "1G";
            bootable = true;
            part-type = "primary";
          }

          {
            name = "swap";
            start = "1G";
            end = "5G";
            part-type = "primary";
            content = {
              type = "swap";
              discardPolicy = "both";
            };
          }

          {
            name = "luks";
            start = "5G";
            end = "100%";
            part-type = "primary";
            content = {
              type = "luks";
              name = "crypted";
              askPassword = true;
              settings = {
                allowDiscards = true;
              };

              content = {
                type = "filesystem";
                format = "ext4";
                mountpoint = "/";
              };
            };
          }
        ];
      };
    };
  };
}
