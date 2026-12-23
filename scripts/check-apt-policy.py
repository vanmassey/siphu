#!/usr/bin/env python3
"""Reject nonfree Debian archive components in APT source configuration."""

from pathlib import Path
import re
import sys

ROOT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
FORBIDDEN = {"contrib", "non-free", "non-free-firmware"}
SOURCE_FILES = list(ROOT.glob("*.list")) + list(ROOT.glob("*.sources")) + [p for p in ROOT.glob("sources.list")]
errors = []

for path in SOURCE_FILES:
    text = path.read_text(encoding="utf-8", errors="replace")
    for line_number, line in enumerate(text.splitlines(), 1):
        stripped = line.strip()
        if not stripped or stripped.startswith("#"):
            continue
        if stripped.startswith(("deb ", "deb-src ")):
            fields = stripped.split()
            found = set(fields[3:]) & FORBIDDEN
        elif re.match(r"(?i)^Components:", stripped):
            found = set(stripped.split(":", 1)[1].split()) & FORBIDDEN
        else:
            continue
        if found:
            errors.append(
                f"{path}:{line_number}: forbidden components: "
                + ", ".join(sorted(found))
            )

if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)

print(f"APT component policy passed for {len(SOURCE_FILES)} source file(s).")
