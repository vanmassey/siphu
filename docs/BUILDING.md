# Building Siphu

## Current state

Siphu now has automated Debian root filesystem and desktop build stages.
GNU Linux-libre integration is being tested in CI. The project is not yet a
finished installer or a released bootable distribution.

## Build host

Use Debian 13 amd64. Install tools from Debian main:

```sh
sudo apt update
sudo apt install debootstrap ca-certificates git python3 qemu-system-x86 e2fsprogs
```

## Bootstrap Debian

```sh
sudo sh scripts/bootstrap-rootfs.sh ./build/rootfs
```

The bootstrap uses debootstrap with only Debian's `main` component. It pins
Trixie, clears inherited APT source fragments, and writes a main-only source
list.

## Install the desktop

```sh
sudo sh scripts/install-desktop.sh ./build/rootfs
```

This installs the proposed base system and MATE package seed without
Recommends. The package closure still needs a complete licence and freedom
audit before release.

## Install GNU Linux-libre

```sh
sudo apt install wget gnupg
sudo sh scripts/install-linux-libre.sh ./build/rootfs
```

The script downloads Freesh's archive keyring package, checks the two
published signing-key fingerprints and the repository's Signed-By,
suite, and component fields, then installs the Linux-libre kernel. Freesh
is an additional third-party package source and is not part of Debian.
Review the upstream documentation and package contents before using it in a
production build.

## Audit and boot-test

```sh
sudo sh scripts/check-initramfs.sh ./build/rootfs
sudo sh scripts/test-qemu-boot.sh ./build/rootfs
```

The initramfs check rejects firmware payload files. The QEMU test creates a
temporary ext4 disk image and attempts to boot it with a virtio disk and
serial console.

## Current limitations

- No live ISO or installer exists yet.
- MATE's complete dependency closure has not passed a release-grade freedom
  audit.
- The kernel and initramfs must pass CI before bootability can be claimed.
- No physical-hardware compatibility testing has been completed.
- Reproducible snapshot pinning and package manifests are still required.

Do not install this prototype over a real machine.

## Next engineering stages

1. Pass the complete rootfs, desktop, kernel, initramfs, and QEMU CI pipeline.
2. Pin Debian snapshot inputs and record package/source manifests.
3. Audit every installed package and dependency for freedom.
4. Add a bootloader and produce a live image.
5. Build and test an installer, recovery path, and upgrade process.
6. Test on physical hardware and publish checksums and build logs.
