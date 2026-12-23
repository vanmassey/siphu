#!/usr/bin/env python3
"""Reject nonfree Debian archive components in every APT source file."""

from pathlib import Path
import re
import sys

ROOT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
FORBIDDEN = {"contrib", "non-free", "non-free-firmware"}
SOURCE_FILES = sorted(
    path for pattern in ("*.list", "*.sources")
    for path in ROOT.rglob(pattern) if path.is_file()
)
errors = []

for path in SOURCE_FILES:
    content = path.read_text(encoding="utf-8", errors="replace")
    for line_number, line in enumerate(content.splitlines(), 1):
        stripped = line.strip()
        if not stripped or stripped.startswith("#"):
            continue
        if stripped.startswith(("deb ", "deb-src ")):
            components = stripped.split()[3:]
        elif re.match(r"(?i)^Components:", stripped):
            components = stripped.split(":", 1)[1].split()
        else:
            continue
        found = set(components) & FORBIDDEN
        if found:
            errors.append(
                f"{path}:{line_number}: forbidden components: "
                + ", ".join(sorted(found))
            )

if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)

print(f"APT component policy passed for {len(SOURCE_FILES)} source file(s).")
