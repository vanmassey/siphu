#!/bin/sh
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root: sudo sh $0 /path/to/rootfs" >&2
    exit 1
fi
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 ROOTFS_DIRECTORY" >&2
    exit 2
fi

ROOTFS=$(realpath -m "$1")
CODENAME=trixie
MIRROR=${SIPHU_DEBIAN_MIRROR:-https://deb.debian.org/debian}
DEBOOTSTRAP_BIN=$(command -v debootstrap)
if [ -f /usr/share/debootstrap/scripts/trixie ]; then
    SCRIPT=/usr/share/debootstrap/scripts/trixie
else
    SCRIPT=/usr/share/debootstrap/scripts/sid
fi
if [ ! -f "$SCRIPT" ]; then
    echo "Your debootstrap installation has no usable Debian suite script." >&2
    echo "Install or update debootstrap, then run make again." >&2
    exit 1
fi

if [ -e "$ROOTFS" ] && [ -n "$(find "$ROOTFS" -mindepth 1 -maxdepth 1 -print -quit)" ]; then
    echo "Refusing to bootstrap into a non-empty directory: $ROOTFS" >&2
    exit 1
fi

mkdir -p "$ROOTFS"
echo "Bootstrapping Debian 13 ($CODENAME), amd64, main only"
debootstrap --arch=amd64 --variant=minbase --components=main \
    --script="$SCRIPT" "$CODENAME" "$ROOTFS" "$MIRROR"

mkdir -p "$ROOTFS/etc/apt"
cat > "$ROOTFS/etc/apt/sources.list" <<EOF
deb $MIRROR $CODENAME main
deb https://security.debian.org/debian-security $CODENAME-security main
deb $MIRROR $CODENAME-updates main
EOF

rm -f "$ROOTFS"/etc/apt/sources.list.d/*.list
rm -f "$ROOTFS"/etc/apt/sources.list.d/*.sources
cat > "$ROOTFS/etc/apt/apt.conf.d/99siphu-freedom-policy" <<'EOF'
APT::Install-Recommends "true";
APT::Install-Suggests "false";
Acquire::AllowInsecureRepositories "false";
EOF

echo "Debian rootfs created at $ROOTFS"
echo "No kernel or desktop has been installed. This is not an installer image."
