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
            name = "swap";
            start = "2MiB";
            end = "4GiB";
            part-type = "primary";
            content = {
              type = "swap";
              discardPolicy = "both";
            };
          }

          {
            name = "root";
            start = "4GiB";
            end = "100%";
            part-type = "primary";
            bootable = true;
            content = {
              type = "filesystem";
              format = "ext4";
              mountpoint = "/";
            };
          }
        ];
      };
    };
  };
}
