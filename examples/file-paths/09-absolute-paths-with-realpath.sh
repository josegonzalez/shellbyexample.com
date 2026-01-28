#!/bin/sh
# `realpath` converts relative paths to absolute paths
# and resolves symlinks along the way. Not all systems
# have realpath, so `readlink -f` is a common fallback.

echo "=== Current directory as absolute path ==="
if command -v realpath >/dev/null 2>&1; then
    echo "realpath .: $(realpath .)"
elif command -v readlink >/dev/null 2>&1; then
    echo "readlink -f .: $(readlink -f .)"
else
    echo "fallback: $PWD"
fi

# A portable function that tries both approaches.
to_absolute() {
    realpath "$1" 2>/dev/null || readlink -f "$1" 2>/dev/null || echo "$PWD/$1"
}

echo ""
echo "=== Portable absolute path ==="
echo "/tmp -> $(to_absolute "/tmp")"
