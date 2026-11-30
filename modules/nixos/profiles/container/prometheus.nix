{
  config,
  lib,
  ...
}:

let
  inherit (lib) mkIf mkOption types;
  cfg = config.profiles.container;
in
{
  options.profiles.container.enableMonitoring = mkOption {
    type = types.bool;
    default = true;
    example = false;
  };

  config = mkIf (cfg.enable && cfg.enableMonitoring) {
    services.prometheus.exporters.node = {
      enable = true;
      port = lib.mkDefault 9100;

      disabledCollectors = [
        "arp"
        "bcache"
        "bonding"
        "btrfs"
        "edac"
        "entropy"
        "fibrechannel"
        "hwmon"
        "infiniband"
        "ipvs"
        "mdadm"
        "nfs"
        "nfsd"
        "nvme"
        "powersupplyclass"
        "rapl"
        "selinux"
        "tapestats"
        "thermal_zone"
        "timex"
        "udp_queues"
        "xfs"
        "zfs"
      ];
    };

    networking.firewall.allowedTCPPorts = [ config.services.prometheus.exporters.node.port ];
  };
}
