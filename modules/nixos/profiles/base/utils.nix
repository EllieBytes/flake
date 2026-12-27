{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) mkIf;
  cfg = config.profiles.base;
in
{
  config = mkIf cfg.enable {
    programs.neovim = {
      enable = lib.mkDefault true;
      defaultEditor = lib.mkDefault true;
      vimAlias = true;
    };

    programs.nh = {
      enable = lib.mkDefault true;
      flake = lib.mkDefault "github:EllieBytes/flake";
      clean.enable = true;
      clean.extraArgs = "--keep 5 --keep-since 7d";
    };

    environment.systemPackages = with pkgs; [
      # Modern Unix.
      bat
      ripgrep
      fd
      dust
      duf
      fzf

      # File handling.
      ouch
      unzip
      _7zz
      yazi
      rclone
      erdtree
      lsof

      # Terminal.
      tmux
      screen

      # Other utils.
      pciutils
      usbutils
      lm_sensors
      smartmontools
      parted
      ethtool
      dmidecode
      nvme-cli
      pv
      git
      strace
      bpftrace
      sysstat
      iotop-c
      sysbench
    ];
  };
}
