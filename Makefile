.DEFAULT_GOAL := run
SHELL := /bin/sh

ROOTFS ?= build/rootfs
SUDO ?= $(if $(filter 0,$(shell id -u)),,sudo)
HOST_PACKAGES := debootstrap debian-archive-keyring qemu-system-x86 e2fsprogs wget gnupg

.PHONY: run build bootstrap desktop kernel audit check-deps clean help

run: build
	$(SUDO) sh scripts/check-initramfs.sh "$(ROOTFS)"
	sh scripts/test-qemu-boot.sh "$(ROOTFS)"

build: kernel

check-deps:
	@missing=0; for command in debootstrap qemu-system-x86_64 mkfs.ext4 wget gpg dpkg-deb; do \
		if ! command -v "$$command" >/dev/null 2>&1; then echo "Missing command: $$command"; missing=1; fi; \
	done; \
	if [ "$$missing" -ne 0 ]; then \
		echo "Install host dependencies with: sudo apt install $(HOST_PACKAGES)"; exit 1; \
	fi

bootstrap: check-deps
	@if [ ! -f build/.bootstrap-complete ] || [ ! -s "$(ROOTFS)/etc/os-release" ]; then \
		set -e; \
		mkdir -p build; \
		$(SUDO) rm -rf "$(ROOTFS)"; \
		rm -f build/.desktop-complete build/.kernel-complete; \
		$(SUDO) sh scripts/bootstrap-rootfs.sh "$(ROOTFS)"; \
		touch build/.bootstrap-complete; \
	else echo "Debian root filesystem already bootstrapped."; fi

desktop: bootstrap
	@if [ ! -f build/.desktop-complete ] || ! $(SUDO) chroot "$(ROOTFS)" dpkg-query -W mate-desktop-environment-core lightdm network-manager >/dev/null 2>&1; then \
		set -e; \
		$(SUDO) sh scripts/install-desktop.sh "$(ROOTFS)"; \
		touch build/.desktop-complete; \
	else echo "MATE desktop already installed."; fi

kernel: desktop
	@if [ ! -f build/.kernel-complete ] || [ ! -d "$(ROOTFS)/boot" ] || ! find "$(ROOTFS)/boot" -maxdepth 1 -type f -name "vmlinuz-*" | grep -q . || ! find "$(ROOTFS)/boot" -maxdepth 1 -type f -name "initrd.img-*" | grep -q .; then \
		set -e; \
		rm -f build/.kernel-complete; \
		$(SUDO) sh scripts/install-linux-libre.sh "$(ROOTFS)"; \
		test -n "$(find "$(ROOTFS)/boot" -maxdepth 1 -type f -name "vmlinuz-*" -print -quit)"; \
		test -n "$(find "$(ROOTFS)/boot" -maxdepth 1 -type f -name "initrd.img-*" -print -quit)"; \
		touch build/.kernel-complete; \
	else echo "Linux-libre kernel and initramfs already installed."; fi

audit: kernel
	$(SUDO) sh scripts/check-initramfs.sh "$(ROOTFS)"
	python3 scripts/audit-package-licenses.py "$(ROOTFS)" > build/license-inventory.tsv

clean:
	rm -rf build

help:
	@echo "make        Build Siphu and launch it in QEMU"
	@echo "make build  Build the Debian rootfs, MATE desktop and Linux-libre kernel"
	@echo "make audit  Build Siphu and create a package licence inventory"
	@echo "make clean  Remove generated build files"
