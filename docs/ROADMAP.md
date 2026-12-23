# Siphu roadmap

## Debian base
- [x] Debian 13 Trixie selected and codename pinned.
- [x] Debian main-only debootstrap bootstrap.
- [x] APT policy checker and regression tests.
- [x] Debian rootfs CI passed; Trixie identity and APT sources verified.
- [x] Generate package-version and copyright-file evidence in CI.
- [ ] Pin Debian snapshot timestamps and bootstrap package versions.

## Kernel and boot
- [x] Document GNU Linux-libre and Freesh packaging/trust requirements.
- [x] Add a Freesh keyring verifier with both published fingerprints.
- [ ] Pass Freesh keyring installation and Linux-libre package installation in CI.
- [ ] Record the exact installed kernel package version and source.
- [x] Add initramfs firmware audit script.
- [x] Add QEMU boot-test script.
- [ ] Pass initramfs audit and QEMU boot test in CI.
- [ ] Add bootloader configuration and a persistent boot menu.
- [ ] Test virtio disk, network, console, and shutdown.

## Desktop
- [x] Install the initial MATE package seed in CI.
- [x] Enable LightDM and NetworkManager in the root filesystem.
- [ ] Audit the full MATE dependency closure for freedom.
- [ ] Build a Siphu desktop metapackage.
- [ ] Add first-run user setup, branding, accessibility, and system tools.

## Installer and release
- [ ] Build a live ISO and installer.
- [ ] Test UEFI and BIOS boot in QEMU.
- [ ] Test installation, updates, rollback, and recovery.
- [ ] Publish source manifests, checksums, and build logs.
- [ ] Test on physical hardware.

## FSF evaluation
- [ ] Complete a release-wide GNU FSDG audit.
- [ ] Resolve all freedom bugs.
- [ ] Submit an exact release for FSF evaluation.
- [ ] Claim endorsement only after formal acceptance.
