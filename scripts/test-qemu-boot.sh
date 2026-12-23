#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 ROOTFS_DIRECTORY" >&2
    exit 2
fi
ROOTFS=$(realpath -e "$1")
command -v qemu-system-x86_64 >/dev/null
command -v mkfs.ext4 >/dev/null
command -v timeout >/dev/null

KERNEL=$(find "$ROOTFS/boot" -maxdepth 1 -type f -name 'vmlinuz-*' | sort -V | tail -n 1)
INITRD=$(find "$ROOTFS/boot" -maxdepth 1 -type f -name 'initrd.img-*' | sort -V | tail -n 1)
if [ -z "$KERNEL" ] || [ -z "$INITRD" ]; then
    echo "A Linux kernel and initramfs are required before QEMU boot testing" >&2
    exit 1
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT HUP INT TERM
IMAGE="$TMP/siphu-rootfs.img"
LOG="$TMP/qemu-serial.log"

echo "Creating a sparse ext4 disk image from the Siphu root filesystem"
truncate -s 4G "$IMAGE"
mkfs.ext4 -F -q -L SIPHU -d "$ROOTFS" "$IMAGE"

echo "Booting Siphu under QEMU with a virtio disk and serial console"
STATUS=0
timeout 120s qemu-system-x86_64 \
    -machine accel=tcg \
    -m 2048 \
    -smp 2 \
    -kernel "$KERNEL" \
    -initrd "$INITRD" \
    -append "root=/dev/vda rw rootwait console=ttyS0" \
    -drive "file=$IMAGE,format=raw,if=virtio" \
    -display none \
    -serial stdio \
    -monitor none \
    -no-reboot >"$LOG" 2>&1 || STATUS=$?

cat "$LOG"
if [ "$STATUS" -ne 124 ] && [ "$STATUS" -ne 0 ]; then
    echo "QEMU exited unexpectedly with status $STATUS" >&2
    exit "$STATUS"
fi
if ! grep -Eiq 'login:|Debian GNU/Linux|Siphu' "$LOG"; then
    echo "QEMU did not reach a recognisable userspace boot state" >&2
    exit 1
fi

echo "QEMU reached userspace successfully."
