# Siphu roadmap

## Debian base
- [x] Debian 13 Trixie selected and codename pinned.
- [x] Debian main-only debootstrap bootstrap.
- [x] APT policy checker and CI.
- [ ] Pin Debian snapshot timestamps and bootstrap package versions.
- [ ] Confirm Debian rootfs CI passes and archive manifests.

## Kernel and boot
- [x] Document GNU Linux-libre and Freesh packaging/trust requirements.\n- [ ] Verify Freesh keyring and repository metadata before integration.\n- [ ] Import GNU Linux-libre 7.4-gnu source and verify upstream signature.
- [ ] Build amd64 kernel and headers as Debian packages.
- [ ] Ensure initramfs contains no nonfree firmware.
- [x] Add initramfs firmware audit and QEMU boot-test scripts.\n- [ ] Pass the initramfs audit and QEMU boot test in CI.\n- [ ] Add bootloader configuration.
- [ ] Test virtio disk, network, console, and shutdown.

## Desktop
- [ ] Audit the full MATE dependency closure.
- [ ] Build Siphu desktop metapackage.
- [ ] Configure LightDM and first-run user setup.
- [ ] Add Siphu branding, accessibility, and system tools.

## Installer and release
- [ ] Build live ISO and installer.
- [ ] Test UEFI and BIOS boot in QEMU.
- [ ] Test installation, updates, rollback, and recovery.
- [ ] Publish source manifests, checksums, and build logs.
- [ ] Test on physical hardware.

## FSF evaluation
- [ ] Complete release-wide GNU FSDG audit.
- [ ] Resolve freedom bugs.
- [ ] Submit exact release for FSF evaluation.
- [ ] Claim endorsement only after formal acceptance.
