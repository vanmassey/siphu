# Building Siphu

## Current state

Siphu has a Debian 13 Trixie root filesystem bootstrap. It is not yet a
finished installer or a complete bootable distribution.

## Build host

Use Debian 13 amd64. Install build tools from Debian main:

```sh
sudo apt update
sudo apt install debootstrap ca-certificates git python3 qemu-system-x86
```

## Bootstrap root filesystem

```sh
sudo sh scripts/bootstrap-rootfs.sh ./build/rootfs
```

The script uses debootstrap with only Debian's `main` component. It pins
Trixie, clears inherited source fragments, and writes an APT source list that
does not enable contrib or non-free components.

## Current limitations

- The root filesystem is not yet bootable by itself.
- Siphu's Linux-libre kernel is not yet packaged or integrated.
- The MATE seed is a proposed package list, not an audited install.
- No installer, initramfs policy, login provisioning, or live ISO exists.
- The build has not yet been tested in QEMU or on physical hardware.

Do not install this prototype over a real machine.

## Next engineering stages

1. Pin Debian snapshot inputs for reproducible rootfs builds.
2. Build GNU Linux-libre and package kernel plus headers as Debian packages.
3. Build an initramfs that contains no nonfree firmware.
4. Boot the rootfs in QEMU using virtio storage and networking.
5. Add audited MATE packages and display manager.
6. Build and test a live ISO and installer.
7. Publish package/source manifests and checksums.
