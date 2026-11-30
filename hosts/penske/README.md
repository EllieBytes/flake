# `penske`

> [!WARNING]
> This system is currently broken, the configuration does not boot.

> [!IMPORTANT]
> This system cannot be installed normally. Please run `build.bash` to build its image.

My Mid-Power server hardware.

## Services

- Tailscale Exit node.
- Grafana OSS.

## System Specifications.

Model: Orange Pi 5 Plus

- CPU: `Rockchip RK3588`
- GPU: `ARM Mali-G610`
- RAM: 16GiB
- DISK:
  1. SanDisk 128GB SD Card.
- FEATURES:
  - NPU.

## Disk Layout.

1. SanDisk 128GB SD Card. `/dev/mmcblk0`
    1. ESP: 498MB
    3. Root: 100%
        - EXT4: `/`
