# Yocto Project for Raspberry Pi 4

This repository contains the Yocto Project setup for building a custom OS for the Raspberry Pi 4, intended for robot projects.

## Prerequisites

- Ubuntu 20.04/22.04 LTS (or compatible Linux distro)
- Git
- Python 3
- GCC
- Make
- Yocto Project dependencies (gawk, wget, git-core, diffstat, unzip, texinfo, gcc-multilib, build-essential, chrpath, socat, cpio, python3, python3-pip, python3-pexpect, xz-utils, debianutils, iputils-ping, python3-git, python3-jinja2, libegl1-mesa, libsdl1.2-dev, pylint3, xterm, zstd, liblz4-tool)

## Project Structure

- `sources/`: Contains the Yocto layers (Poky, Meta-OE, Meta-RaspberryPi).
- `build/`: The build directory (configuration and output).

## Setup

1.  Clone this repository:
    ```bash
    git clone https://github.com/westerngazoo/rpi-robot-os.git
    cd rpi-robot-os
    ```

2.  Initialize submodules (if applicable):
    ```bash
    git submodule update --init --recursive
    ```

## Compilation

1.  Initialize the build environment:
    ```bash
    source sources/poky/oe-init-build-env build
    ```

2.  Build the image (e.g., core-image-base):
    ```bash
    bitbake core-image-base
    ```

## Flashing to SD Card

After a successful build, the image will be located in `tmp/deploy/images/raspberrypi4-64/`.

Use `bmaptool` or `dd` to flash the `.wic.bz2` file to your SD card:

```bash
sudo bmaptool copy tmp/deploy/images/raspberrypi4-64/core-image-base-raspberrypi4-64.wic.bz2 /dev/sdX
```
(Replace `/dev/sdX` with your SD card device).

## Notes

- Machine: `raspberrypi4-64`
- Distro: Poky (default)
