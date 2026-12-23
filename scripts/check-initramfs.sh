#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 ROOTFS_DIRECTORY" >&2
    exit 2
fi
ROOTFS=$(realpath -e "$1")
INITRD=$(find "$ROOTFS/boot" -maxdepth 1 -type f -name 'initrd.img-*' | sort -V | tail -n 1)
if [ -z "$INITRD" ]; then
    echo "No initramfs found in $ROOTFS/boot" >&2
    exit 1
fi
if [ ! -x "$ROOTFS/usr/bin/lsinitramfs" ] && [ ! -x "$ROOTFS/usr/sbin/lsinitramfs" ]; then
    echo "lsinitramfs is not installed in the root filesystem" >&2
    exit 1
fi

LIST=$(mktemp)
trap 'rm -f "$LIST"' EXIT HUP INT TERM
chroot "$ROOTFS" lsinitramfs "/boot/$(basename "$INITRD")" > "$LIST"

if grep -E '(^|/)firmware/[^/]+ ' "$LIST"; then
    echo "Firmware payloads found in initramfs; review before release" >&2
    exit 1
fi
if grep -E '(^|/)firmware/[^/]+$' "$LIST"; then
    echo "Firmware files found in initramfs; review before release" >&2
    exit 1
fi

echo "No firmware payload files found in the generated initramfs."
