# Siphu GNU/Linux

Siphu is a Debian-derived GNU/Linux distribution project aiming to provide a
usable desktop system made exclusively from free software and eventually
qualify for evaluation against the GNU Free System Distribution Guidelines.

**Status: experimental development. Not yet installable. Not FSF-endorsed.**

## Technical base

- Debian 13 "trixie" Stable, pinned by codename.
- Debian archive component: `main` only.
- Kernel: GNU Linux-libre, with Siphu packaging and integration.
- Init: systemd from Debian main.
- Package manager: APT, configured for Siphu's reviewed repositories.
- Desktop: MATE, pending full dependency and licence audit.
- Initial architecture: amd64.

Debian 13 Trixie is the current stable release. Siphu pins the codename rather
than tracking the moving `stable` alias. See
https://www.debian.org/releases/trixie/

## Build status

The repository now contains an automated Debian rootfs bootstrap, a MATE
desktop installation stage, a Freesh/Linux-libre integration script with signing-key checks,
initramfs firmware checks, and a QEMU boot test. GitHub Actions exercises the
build pipeline. It does not yet produce a finished live ISO or installer.

See [Building](docs/BUILDING.md), [Kernel integration](docs/KERNEL.md),
[Roadmap](docs/ROADMAP.md), and the [FSDG audit register](docs/FSDG-COMPLIANCE.md).

## Freedom policy

Siphu excludes Debian `contrib`, `non-free`, and `non-free-firmware`.
The final system must not ship nonfree firmware, proprietary drivers, nonfree
applications, codecs, fonts, browser components, documentation, or package
recommendations. Every installed package and its transitive dependencies must
be audited. A Debian `main` origin is a starting point, not automatic proof
that Siphu itself meets the GNU FSDG.

Siphu is not currently endorsed or listed by the FSF. Do not claim endorsement
or use FSF marks before formal approval.
