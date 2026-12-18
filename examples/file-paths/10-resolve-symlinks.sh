#!/bin/sh
# Symlinks can make two different paths point to the
# same file. Resolving symlinks to their canonical
# (true) path avoids processing the same file twice
# or operating on the wrong location.

# Resolve a path to its canonical form using realpath
# or readlink as a fallback.
if command -v realpath >/dev/null 2>&1; then
    echo "Canonical /usr/bin: $(realpath /usr/bin)"
elif command -v readlink >/dev/null 2>&1; then
    echo "Canonical /usr/bin: $(readlink -f /usr/bin 2>/dev/null || echo "/usr/bin")"
fi

# On many systems /usr/bin is a symlink, so the
# canonical path may differ from the input.
echo ""
echo "=== Why this matters ==="
echo "Two paths might be the same file:"
echo "  /usr/bin"
if command -v realpath >/dev/null 2>&1; then
    echo "  -> $(realpath /usr/bin)"
fi
