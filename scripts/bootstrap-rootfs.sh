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
CODENAME=${SIPHU_DEBIAN_CODENAME:-trixie}
MIRROR=${SIPHU_DEBIAN_MIRROR:-https://deb.debian.org/debian}

case "$CODENAME" in
    *[!a-zA-Z0-9.-]*|'')
        echo "Invalid Debian codename: $CODENAME" >&2
        exit 2
        ;;
esac
if [ -e "$ROOTFS" ] && [ -n "$(find "$ROOTFS" -mindepth 1 -maxdepth 1 -print -quit)" ]; then
    echo "Refusing to bootstrap into a non-empty directory: $ROOTFS" >&2
    exit 1
fi

mkdir -p "$ROOTFS"
echo "Bootstrapping Debian $CODENAME (main only) into $ROOTFS"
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

echo "Debian base installed. Review sources.list before installing packages."
echo "Siphu Linux-libre kernel and desktop are not installed yet."
