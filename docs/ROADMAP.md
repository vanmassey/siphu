# Siphu roadmap

## Debian foundation
- [x] Public repository and project policy.
- [x] Select Debian Stable as upstream.
- [x] Restrict APT policy to Debian main.
- [x] Add minimal Debian rootfs bootstrap.
- [ ] Pin Debian Stable codename and snapshot date.
- [ ] Add automated rootfs build testing.

## Kernel and boot
- [ ] Build GNU Linux-libre for amd64.
- [ ] Package kernel and headers as Debian packages.
- [ ] Build initramfs without nonfree firmware.
- [ ] Boot rootfs in QEMU with virtual hardware.

## Desktop
- [ ] Audit MATE package closure.
- [ ] Create Siphu desktop metapackage.
- [ ] Add artwork, defaults, accessibility, and first-run setup.
- [ ] Verify every default application and recommendation is free.

## Installer and release
- [ ] Produce live ISO and installer.
- [ ] Test UEFI and BIOS installation in QEMU.
- [ ] Add package update and security response process.
- [ ] Publish source manifests, checksums, and build logs.
- [ ] Test on physical laptops.

## FSF evaluation
- [ ] Complete full GNU FSDG audit.
- [ ] Resolve all freedom bugs.
- [ ] Submit a complete release for FSF evaluation.
- [ ] Claim endorsement only after formal acceptance.
