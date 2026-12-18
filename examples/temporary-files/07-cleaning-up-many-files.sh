#!/bin/sh
# A trap can clean up several files at once by listing
# them all in the `rm` command. But every new temp file
# means updating the trap, and it's easy to forget one.
#
# The simpler pattern uses a temp directory: create one
# directory, put every temporary file inside it, and have
# the trap remove the whole directory.
#
# Each block runs in a subshell so its trap fires when the
# block ends.

# Listing each file works...
(
    sorted=$(mktemp)
    counts=$(mktemp)
    trap 'rm -f "$sorted" "$counts"' EXIT
    echo "Tracking two files: $sorted $counts"
)

# ...but one directory is easier to manage
workdir=$(mktemp -d)
(
    trap 'rm -rf "$workdir"' EXIT
    echo "a" >"$workdir/sorted.txt"
    echo "b" >"$workdir/counts.txt"
    echo "c" >"$workdir/report.txt"
    echo "Files in $workdir:"
    ls "$workdir"
)

if [ -d "$workdir" ]; then
    echo "Left behind: $workdir"
else
    echo "Removed $workdir and everything in it"
fi
