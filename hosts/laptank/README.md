# `laptank`

My field laptop, not designed for daily driving.

Largely designed for FRC tech/logistics.

## System Specifications.

Model: Getac S400G3

- CPU: `Intel, Core i7-4712MQ`
- GPU: `Integrated`
- RAM: 8GiB
- DISK:
  1. PNY CS900 500GB.
- FEATURES:
  - Touchscreen
  - WWAN
  - Smart-Card
  - Fingerprint Reader

## Disk Layout.

1. PNY CS900 500GB. `/dev/sda`
    1. Boot: 0.98GB
        - No FS, GRUB reserved.
    2. Swap: 4GB
    3. Crypt (LUKS2):
        - EXT4: `/`
