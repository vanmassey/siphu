# GNU FSDG compliance register

This is a working checklist, not proof of compliance. The FSF evaluates the
complete operating system, installation media, repositories, and project
recommendations.

## Upstream and package policy

- [ ] Track a supported Debian Stable release and record exact snapshot.
- [x] APT source configuration contains only Debian `main`.
- [ ] Ensure no installer or live image imports Debian nonfree firmware.
- [ ] Audit every package and its complete dependency closure.
- [ ] Exclude `contrib`, `non-free`, and `non-free-firmware`.
- [ ] Replace the Debian kernel with GNU Linux-libre.
- [ ] Ensure initramfs generation cannot include nonfree firmware.
- [ ] Audit bootloader, microcode, drivers, codecs, fonts, browser, and desktop.
- [ ] Ensure no proprietary software is recommended in manuals or support.
- [ ] Remove telemetry, DRM, spyware, and back doors.
- [ ] Publish source, build scripts, checksums, and package manifests.
- [ ] Maintain a process for reporting and fixing freedom bugs.

## Package audit record

For each package in a release, record exact name/version, licence, upstream
source and hash, dependencies, firmware status, include/exclude decision,
reviewer, and date. CI generates a package inventory and hashes the installed
Debian copyright files as evidence. The inventory is a review aid, not an
automated licence approval; every package still requires human review.

## Release gate

Compare the complete release with the
[GNU Free System Distribution Guidelines](https://www.gnu.org/distros/free-system-distribution-guidelines.html).
Debian's `main` is a useful starting point, but using it alone does not
automatically establish FSDG compliance. Audit Siphu's own changes, kernel,
installer, firmware handling, repositories, documentation, and recommendations.

Do not claim FSF endorsement or use FSF marks before formal approval.
