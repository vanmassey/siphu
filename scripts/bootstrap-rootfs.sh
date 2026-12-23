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
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT HUP INT TERM

# Older host distributions may ship debootstrap without a Trixie script.
# Use the official Debian package privately instead of modifying the host OS.
if [ ! -f /usr/share/debootstrap/scripts/trixie ]; then
    echo "Host debootstrap lacks the Trixie script; downloading Debian debootstrap 1.0.141"
    wget --https-only -O "$TMP/debootstrap.deb" \\
        https://deb.debian.org/debian/pool/main/d/debootstrap/debootstrap_1.0.141_all.deb
    dpkg-deb -x "$TMP/debootstrap.deb" "$TMP/debootstrap"
    DEBOOTSTRAP_BIN="$TMP/debootstrap/usr/sbin/debootstrap"
    DEBOOTSTRAP_DIR="$TMP/debootstrap/usr/share/debootstrap"
    export DEBOOTSTRAP_DIR
fi

if [ -e "$ROOTFS" ] && [ -n "$(find "$ROOTFS" -mindepth 1 -maxdepth 1 -print -quit)" ]; then
    echo "Refusing to bootstrap into a non-empty directory: $ROOTFS" >&2
    exit 1
fi

mkdir -p "$ROOTFS"
echo "Bootstrapping Debian 13 ($CODENAME), amd64, main only"
debootstrap --arch=amd64 --variant=minbase --components=main \
    "$CODENAME" "$ROOTFS" "$MIRROR"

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
