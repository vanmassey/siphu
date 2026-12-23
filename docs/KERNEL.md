Siphu kernel integration

Current target

The initial kernel target is GNU Linux-libre 7.4-gnu for amd64. This is the
current upstream Linux-libre release selected for development, not a promise
that every later Siphu image will ship this exact kernel version.

Upstream publishes Linux-libre source releases and Freesh, a Debian-package
distribution for multiple architectures, including amd64. Freesh documents
the linux-libre and linux-libre-lts package names and provides corresponding
header packages when needed.

Upstream references

https://www.fsfla.org/ikiwiki/selibre/linux-libre/
https://www.fsfla.org/ikiwiki/selibre/linux-libre/freesh.en.html
https://linux-libre.fsfla.org/pub/linux-libre/freesh/

Trust and packaging rules

Do not add an unauthenticated package source. Freesh documents a dedicated
freesh-archive-keyring package. Its documentation says that the package
installs the archive signing keys, repository configuration, and APT
preferences. The documented primary key fingerprints are:

F611 A908 FFA1 65C6 9958 4ED4 9D0D B31B 545A 3198
A8CA A4A2 EB65 5D07 BA1F 367B C338 CAA4 FA70 0A3A

Before enabling Freesh in a Siphu build, independently verify the keyring
package, inspect its contents, confirm the fingerprints through an
independent trusted channel, and review the repository metadata and package
source. Do not silently import its APT configuration into the base system.

The kernel package and all installed modules must be checked for freedom.
The initramfs must not contain proprietary firmware. Hardware support must
be tested without adding nonfree firmware as a workaround. A missing device
must be documented honestly.

Initial integration sequence

1. Verify the Freesh archive keyring and repository metadata.
2. Inspect the amd64 linux-libre package version and its matching source.
3. Record package hashes, signatures, source references, and licence review.
4. Install the kernel in a clean Debian Trixie root filesystem.
5. Generate an initramfs and scan it for prohibited firmware.
6. Confirm that GRUB discovers the kernel and that the machine boots.
7. Test networking, storage, graphics, suspend, and input on supported
   hardware, including the project's Acer test laptop when available.
8. Record every failure and any hardware that requires unavailable firmware.

Current status

No kernel package is yet integrated into the Siphu root filesystem. The
rootfs bootstrap intentionally installs no kernel. Kernel integration remains
a separate milestone and the project must not claim to be bootable until the
tests above pass.
