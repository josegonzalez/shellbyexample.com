#!/bin/sh
# `basename` accepts an optional suffix argument to
# strip from the filename. This is useful for removing
# file extensions.

path="/home/user/documents/report.txt"
echo "With extension: $(basename "$path")"
echo "Without .txt:   $(basename "$path" .txt)"

# Combining dirname and basename lets you rebuild
# a path with a different extension — a common
# operation for file format conversion scripts.
echo ""
echo "=== Rebuild with new extension ==="
dir=$(dirname "$path")
name=$(basename "$path" .txt)
newpath="$dir/$name.pdf"
echo "Original: $path"
echo "Converted: $newpath"

# The suffix must match exactly — if it doesn't,
# basename returns the name unchanged.
echo ""
echo "=== Non-matching suffix ==="
echo "Strip .csv from report.txt: $(basename "$path" .csv)"
