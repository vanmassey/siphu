# Siphu GNU/Linux

Siphu is an independent GNU/Linux distribution project. Its objective is to
produce a practical, user-friendly operating system that can be submitted to
the Free Software Foundation for evaluation against the GNU Free System
Distribution Guidelines (GNU FSDG).

**Current status: early development. Not yet installable. Not FSF-endorsed.**

## Foundation

Siphu is being built on GNU Guix System rather than maintaining a separate
package manager and base operating system from scratch. Guix System already
provides GNU userland, the Linux-libre kernel, GNU Shepherd, and declarative
system configuration. Siphu's work is to define, audit, test, document, and
release a coherent distribution on top of that foundation.

Initial target: x86_64 PCs and laptops.

## Build the system

On a working GNU Guix System installation:

```sh
guix system build config/siphu.scm
```

This evaluates and builds the system configuration. It does not yet produce a
finished installer. See [Building](docs/BUILDING.md).

## Freedom policy

- Linux-libre kernel; no proprietary kernel modules.
- No nonfree firmware in installation media or the installed system.
- No nonfree applications, codecs, fonts, drivers, or documentation.
- No nonfree software repositories or installation instructions.
- No telemetry, DRM, spyware, or back doors.
- Publish source, build instructions, checksums, and package audit records.
- Correct reported freedom bugs promptly.

A package's presence in Guix does not automatically mean Siphu may include it.
Every selected package and its dependencies must be checked.

## FSF status

Siphu is not currently endorsed or listed by the FSF. Endorsement is a future
goal, not a claim. A complete, installable release must be audited against the
current GNU FSDG and submitted to the FSF. See
[the compliance register](docs/FSDG-COMPLIANCE.md).

## Development

See [the roadmap](docs/ROADMAP.md), [build notes](docs/BUILDING.md), and
[contributing guide](CONTRIBUTING.md).
