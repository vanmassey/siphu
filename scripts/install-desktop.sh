#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 ROOTFS_DIRECTORY" >&2
    exit 2
fi

ROOTFS=$(realpath -e "$1")
if [ ! -x "$ROOTFS/usr/bin/apt-get" ]; then
    echo "Not a Debian root filesystem: $ROOTFS" >&2
    exit 1
fi
if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root: sudo sh $0 ROOTFS_DIRECTORY" >&2
    exit 1
fi

REPO_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
SEED="$REPO_ROOT/config/packages/desktop-mate.txt"
CHECKER="$REPO_ROOT/scripts/check-apt-policy.py"

python3 "$CHECKER" "$ROOTFS/etc/apt"
PACKAGES=$(sed -e 's/#.*//' -e '/^[[:space:]]*$/d' "$SEED")
if [ -z "$PACKAGES" ]; then
    echo "Package seed is empty" >&2
    exit 1
fi

echo "Installing the proposed Siphu base and MATE package set"
chroot "$ROOTFS" apt-get update
# Intentional word splitting: each non-comment seed line is one package name.
# shellcheck disable=SC2086
chroot "$ROOTFS" apt-get install --yes --no-install-recommends $PACKAGES

mkdir -p "$ROOTFS/etc/siphu"
cat > "$ROOTFS/etc/siphu/build-profile" <<'EOF'
distribution=Siphu
base=Debian-13-Trixie
archive-components=main
desktop=MATE
kernel=GNU-Linux-libre-pending
EOF

if command -v systemctl >/dev/null 2>&1; then
    systemctl --root="$ROOTFS" enable NetworkManager.service
    systemctl --root="$ROOTFS" enable lightdm.service
    systemctl --root="$ROOTFS" enable serial-getty@ttyS0.service
fi

python3 "$CHECKER" "$ROOTFS/etc/apt"
echo "MATE package installation completed. Kernel and boot image are still separate stages."
