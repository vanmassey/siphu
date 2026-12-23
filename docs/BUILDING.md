# Building Siphu

## Current state

Siphu is in early development. The repository defines a Debian-derived build
layout and a first root-filesystem bootstrap script. It does not yet produce a
finished ISO installer.

## Build host

Use a Debian Stable amd64 machine or VM. Install the free build dependencies
from Debian's `main` component:

```sh
sudo apt install debootstrap ca-certificates git python3
```

The bootstrap script requires root privileges and a network connection.

## Create a minimal Debian root filesystem

From the repository root:

```sh
sudo sh scripts/bootstrap-rootfs.sh ./build/rootfs
```

The script uses Debian's debootstrap with `main` as the only component and
writes an APT source list that contains only `main`. It deliberately does not
install a Debian kernel; Siphu's Linux-libre kernel is a separate build step.

## Important

This is an engineering bootstrap, not a finished operating system image.
It has not yet been validated as an installer, and the Linux-libre kernel
package integration is still under development. Do not install it over a
real machine or point it at a production disk.

## Next build stages

1. Pin a Debian Stable release and snapshot.
2. Build and package GNU Linux-libre for amd64.
3. Integrate the kernel, initramfs, bootloader, and hardware support.
4. Add a minimal MATE desktop after auditing its full dependency closure.
5. Build a live ISO and installer.
6. Test boot, install, upgrades, and hardware in QEMU.
7. Publish complete package and source manifests.
