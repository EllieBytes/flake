{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nmap
    tcpdump
    wireshark
    mtr
    openssh
    rsync
    can-utils
    usbutils
    pciutils
    minicom
    v4l-utils
  ];
}
