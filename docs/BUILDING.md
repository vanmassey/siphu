# Building Siphu

## Current state

Siphu has an initial Guix System configuration. It is not yet a bootable
installer and has not been tested on physical hardware.

## Requirements

- x86_64 GNU Guix System host
- Working Guix installation
- Network access to obtain source packages
- Storage for the Guix store and build outputs

## Build

From the repository root:

```sh
guix system build config/siphu.scm
```

The GRUB target and filesystem label in the configuration are placeholders.
Adapt them to the actual target before deployment. A successful system
derivation build is not the same as a tested installation image.

## Next steps

1. Pin Guix channels to a reviewed commit.
2. Build on a clean Guix host.
3. Create an x86_64 installer image with Guix image tooling.
4. Boot it in QEMU and test installation, networking, storage, shutdown,
   upgrades, and rollback.
5. Audit the full package closure and image contents.
6. Add a desktop only after auditing all dependencies.
