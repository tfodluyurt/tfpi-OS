# TFPi OS

A custom Yocto Linux distribution for the Raspberry Pi 4, built on the Poky Scarthgap LTS release. TFPi OS is designed for headless edge deployments with built-in support for containerized applications and over-the-air updates.

## Core Features

* **OTA Updates & Rollbacks:** Integrated RAUC support for A/B partitioning with signed OTA images. U-Boot is configured for automatic system rollback to a known-good partition if an update fails to boot.
* **Persistent Data:** Includes a custom third partition (`/data`) that automatically expands on the very first boot to claim all remaining space on the SD card.
* **Headless Networking:** Wi-Fi credentials are automatically injected via environment variables (`WIFI_SSID` & `WIFI_PASS`) during the build. The interface defaults to a static IP of `192.168.1.24`.
* **Secure Access:** UART (`ttyS0` on pins 8 & 10) is enabled for direct root login. Remote SSH access is restricted to the `tfo` user and strictly requires the generated SSH keys (no password authentication).
* **Container Ready:** The default image ships with Docker and Docker Compose. *(Note: A known Go cross-compilation bug in the upstream Scarthgap recipe causes the Docker daemon to cleanly restart on its first container execution after a host reboot. It functions normally afterward.)*
* **Minimal Footprint:** The `tfpi-image-minimal` target strips out the container stack and other utilities, shrinking the rootfs from ~400MB down to ~150MB for highly constrained deployments.
* **Automated Security:** SSH key pairs and RAUC OTA signing keys can be automatically generated using the included `Makefile`.

## Build Instructions

Clone the repository and initialize the Yocto build environment:

```bash
git clone --recurse-submodules [https://github.com/tfodluyurt/tfpi-OS.git](https://github.com/tfodluyurt/tfpi-OS.git)
cd tfpi-os
source layers/poky/oe-init-build-env build
```

Ensure your build/conf/local.conf targets the TFPi OS distribution:
```bash
MACHINE = "raspberrypi4-64"
DISTRO = "tfpi"
```

To build the standard Docker-enabled image and its update bundle:
```bash
bitbake tfpi-image
bitbake tfpi-update-bundle
```

To build the minimal, non-containerized image:
```bash
bitbake tfpi-image-minimal
bitbake tfpi-update-bundle-minimal
```

## Application Development (SDK)

You can generate a cross-compilation SDK from this Yocto build to develop applications for the target hardware.

```bash
bitbake -c populate_sdk tfpi-image
```

This generates an installation script located at:
build/tmp/deploy/sdk/tfpi-glibc-x86_64-tfpi-image-cortexa72-raspberrypi4-64-toolchain-<version>.sh

Executing this script installs the cross-compilation toolchain and libraries into /opt/tfpi/<version> by default. An example CMake-based application utilizing this toolchain can be found in the test-app directory.
Roadmap

    [ ] Add a hardware watchdog timer and kicker service.

    [ ] Implement a custom RAUC "mark good" notification system.

    [ ] Add static IP configuration support for wired Ethernet connections.

    [ ] Add a build configuration option for the Wi-Fi country code.