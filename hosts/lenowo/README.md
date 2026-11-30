# `lenowo`

My daily driver laptop.

## System Specifications.

Model: Lenovo V15 G4

- CPU: `Intel, Core i5-13420H`
- GPU: `Integrated`
- RAM: 16GiB
- DISK:
  1. Samsung 990 EVO 1TB.
  2. Hitachi HTS727550A9E364 500GB.

## Disk Layout.

1. Samsung 990 EVO 1TB. `/dev/nvme0n1`
    1. ESP: 4GB
    2. Swap (encrypted): 1GB
    3. Swap (resume): 17GB
    4. Crypt (LUKS2): 100%
      - BTRFS
        - Subvol /rootfs: `/`
        - Subvol /home: `/home`
        - Subvol /nix: `/nix`

2. Hitachi HTS727550A9E364 500GB. `/dev/sda`
    1. Public Data: 50%
        - EXT4: `/mnt/public`
    2. Private Data (LUKS2): 100%
        - EXT4
