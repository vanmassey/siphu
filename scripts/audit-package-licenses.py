#!/usr/bin/env python3
"""Create a review inventory of installed Debian package copyright files."""

from hashlib import sha256
from pathlib import Path
import subprocess
import sys

if len(sys.argv) != 2:
    raise SystemExit("Usage: audit-package-licenses.py ROOTFS_DIRECTORY")

root = Path(sys.argv[1]).resolve()
admin = root / "var/lib/dpkg"
if not admin.is_dir():
    raise SystemExit(f"No dpkg database found under {root}")

fmt = r"${binary:Package}\t${Version}\t${source:Package}\n"
result = subprocess.run(
    ["dpkg-query", f"--admindir={admin}", "-W", f"-f={fmt}"],
    check=True,
    text=True,
    capture_output=True,
)
print("package\tversion\tsource\tcopyright_file\tsha256\tstatus")
for line in sorted(result.stdout.splitlines()):
    fields = line.split("\t")
    if len(fields) != 3:
        continue
    package, version, source = fields
    base = package.split(":", 1)[0]
    copyright_file = root / "usr/share/doc" / base / "copyright"
    if copyright_file.is_file():
        digest = sha256(copyright_file.read_bytes()).hexdigest()
        status = "REVIEW_REQUIRED"
        location = f"/usr/share/doc/{base}/copyright"
    else:
        digest = ""
        status = "MISSING_COPYRIGHT_FILE"
        location = ""
    print("\t".join((package, version, source or base, location, digest, status)))
