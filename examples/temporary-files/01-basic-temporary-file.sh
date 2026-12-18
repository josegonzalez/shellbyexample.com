#!/bin/sh
# Scripts often need somewhere to put data for a short
# time: intermediate results, input for another command,
# or output to check before using it. The `mktemp`
# command creates a new, empty temporary file and prints
# its path.
#
# Capture that path with command substitution so you can
# use it, and remove the file when you're done.

tmpfile=$(mktemp)
echo "Created temp file: $tmpfile"

# Write to it and read it back like any other file
echo "Hello, temp!" >"$tmpfile"
echo "Contents: $(cat "$tmpfile")"

# Temp files are not removed for you
rm "$tmpfile"
echo "Removed: $tmpfile"
