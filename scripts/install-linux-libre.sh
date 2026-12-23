#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 ROOTFS_DIRECTORY" >&2
    exit 2
fi
if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root: sudo sh $0 ROOTFS_DIRECTORY" >&2
    exit 1
fi

ROOTFS=$(realpath -e "$1")
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT HUP INT TERM

DEB="$TMP/freesh-archive-keyring_1.3_all.deb"
URL="https://linux-libre.fsfla.org/pub/linux-libre/freesh/pool/main/f/freesh-archive-keyring/freesh-archive-keyring_1.3_all.deb"

command -v wget >/dev/null
command -v dpkg-deb >/dev/null
command -v gpg >/dev/null

echo "Downloading the Freesh archive keyring package"
wget --https-only --output-document="$DEB" "$URL"
dpkg-deb --contents "$DEB"
mkdir "$TMP/unpacked"
dpkg-deb --extract "$DEB" "$TMP/unpacked"

KEYRING="$TMP/unpacked/usr/share/keyrings/freesh-archive-keyring.gpg"
test -s "$KEYRING"

FINGERPRINTS=$(gpg --no-default-keyring --keyring "$KEYRING" --list-keys --with-colons 2>/dev/null |
    awk -F: '$1 == "fpr" { print toupper($10) }')
printf '%s\n' "$FINGERPRINTS" | grep -qx 'F611A908FFA165C699584ED49D0DB31B545A3198'
printf '%s\n' "$FINGERPRINTS" | grep -qx 'A8CAA4A2EB655D07BA1F367BC338CAA4FA700A3A'

SOURCE="$TMP/unpacked/etc/apt/sources.list.d/freesh.sources"
test -s "$SOURCE"
grep -q 'Signed-By: /usr/share/keyrings/freesh-archive-keyring.gpg' "$SOURCE"
grep -q 'Suites: freesh' "$SOURCE"
grep -q 'Components: main' "$SOURCE"
if grep -Eiq 'Components:.*(contrib|non-free)' "$SOURCE"; then
    echo "Freesh source enables a forbidden archive component" >&2
    exit 1
fi

echo "Freesh key fingerprints and source configuration verified"
# The minimal rootfs does not contain gpgv, which dpkg requires to configure
# the Freesh keyring package. Install it from Debian main first.
chroot "$ROOTFS" apt-get update
chroot "$ROOTFS" apt-get install --yes gpgv
cp "$DEB" "$ROOTFS/tmp/freesh-archive-keyring.deb"
chroot "$ROOTFS" dpkg -i /tmp/freesh-archive-keyring.deb
rm -f "$ROOTFS/tmp/freesh-archive-keyring.deb"

chroot "$ROOTFS" apt-get update
chroot "$ROOTFS" apt-get install --yes linux-libre

KERNEL=$(chroot "$ROOTFS" dpkg-query -W -f='${Version}' 'linux-image-*' 2>/dev/null |
    grep -m1 . || true)
if [ -z "$KERNEL" ]; then
    echo "No linux-image package was recorded after installing linux-libre" >&2
    exit 1
fi

if ! find "$ROOTFS/boot" -maxdepth 1 -type f -name "vmlinuz-*" -print -quit | grep -q .; then
    echo "The linux-libre package is recorded, but no kernel image exists in $ROOTFS/boot" >&2
    exit 1
fi
if ! find "$ROOTFS/boot" -maxdepth 1 -type f -name "initrd.img-*" -print -quit | grep -q .; then
    echo "The linux-libre package is recorded, but no initramfs exists in $ROOTFS/boot" >&2
    exit 1
fi

echo "Installed GNU Linux-libre kernel package version: $KERNEL"
echo "Kernel image and initramfs are present in $ROOTFS/boot."
