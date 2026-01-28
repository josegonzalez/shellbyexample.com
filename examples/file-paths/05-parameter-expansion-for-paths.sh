#!/bin/sh
# Shell parameter expansion can extract path components
# without spawning external commands. This is faster
# than dirname/basename because it runs inside the
# shell itself — no subshell needed.

file="/path/to/document.tar.gz"
echo "Original: $file"
echo ""

# ${var%/*} removes the shortest match of /* from the
# end — equivalent to dirname.
echo "Directory (dirname):    ${file%/*}"

# ${var##*/} removes the longest match of */ from the
# start — equivalent to basename.
echo "Filename (basename):    ${file##*/}"

# ${var##*.} removes the longest match of *. from the
# start — gives the last extension.
echo "Extension:              ${file##*.}"

# ${var%.*} removes the shortest match of .* from the
# end — strips the last extension.
echo "Without last extension: ${file%.*}"

# These can be combined for complex operations without
# any external commands.
echo ""
echo "=== Combined ==="
echo "Base without ext: $(basename "${file%.*}")"
echo "Dir + new ext: ${file%/*}/$(basename "${file%.*}").md"
