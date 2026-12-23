# Siphu GNU/Linux

Siphu is a Debian-derived GNU/Linux distribution project. Its goal is to
provide a practical desktop operating system made exclusively from free
software, suitable for eventual evaluation against the GNU Free System
Distribution Guidelines (GNU FSDG).

**Status: early development. Not yet installable. Not FSF-endorsed.**

## Base system

Siphu follows a downstream distribution model similar to Trisquel's approach:
track a stable upstream, maintain a cleaned package set, replace components
that do not meet the project's freedom policy, and publish Siphu-specific
configuration and artwork.

- Upstream: Debian Stable.
- Repository policy: Debian `main` only.
- Kernel: GNU Linux-libre, built and packaged by Siphu.
- Init: Debian's systemd base initially; any change requires a technical and
  freedom audit.
- Package manager: APT with Siphu-controlled repository configuration.
- Desktop target: MATE, with a complete dependency audit.
- Initial architecture: amd64.

Debian's `contrib`, `non-free`, and `non-free-firmware` components are
excluded. Siphu will not use Debian installation media that bundles nonfree
firmware. Debian documents that these components contain software outside
Debian's free `main` system:
https://www.debian.org/doc/manuals/debian-reference/ch02.en.html

## Repository layout

- `config/apt/`: Siphu's APT source policy.
- `config/packages/`: package seeds and exclusion lists.
- `scripts/`: repository preparation and build tooling.
- `docs/`: build instructions, roadmap, and freedom audits.

## Development

Read [the build guide](docs/BUILDING.md), [the roadmap](docs/ROADMAP.md), and
[the FSDG compliance register](docs/FSDG-COMPLIANCE.md).

## FSF status

Siphu is not endorsed or listed by the FSF. Endorsement is a goal, not a claim.
A complete release must be audited and submitted to the FSF. Do not use FSF
endorsement language or marks before formal approval.
