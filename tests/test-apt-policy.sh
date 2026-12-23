#!/bin/sh
set -eu

CHECKER="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)/scripts/check-apt-policy.py"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT HUP INT TERM

mkdir -p "$TMP/etc/apt/sources.list.d/nested"
cat > "$TMP/etc/apt/sources.list" <<'EOF'
deb https://deb.debian.org/debian trixie main
EOF
cat > "$TMP/etc/apt/sources.list.d/nested/free.sources" <<'EOF'
Types: deb
URIs: https://deb.debian.org/debian
Suites: trixie
Components: main
EOF

python3 "$CHECKER" "$TMP/etc/apt"

cat > "$TMP/etc/apt/sources.list.d/nested/bad.sources" <<'EOF'
Types: deb
URIs: https://example.invalid/debian
Suites: trixie
Components: main non-free-firmware
EOF

if python3 "$CHECKER" "$TMP/etc/apt"; then
    echo "ERROR: checker accepted non-free-firmware" >&2
    exit 1
fi

echo "APT policy regression tests passed."
