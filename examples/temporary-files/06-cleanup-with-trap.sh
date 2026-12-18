#!/bin/sh
# Removing temp files at the end of a script only works if
# the script reaches the end. An error, an early `exit`, or
# Ctrl-C would leave the files behind.
#
# As we saw in the traps example, `trap '...' EXIT` runs a
# command whenever the shell exits, for any reason. Set it
# right after creating the temp file. The `-f` flag keeps
# `rm` quiet if the file is already gone.
#
# In a real script the trap goes at the top level. Here the
# work runs in a subshell `( ... )` so we can watch the
# trap fire when it exits early.

tmpfile=$(mktemp)

(
    trap 'rm -f "$tmpfile"' EXIT

    echo "Working with $tmpfile"
    echo "data" >"$tmpfile"

    echo "Something went wrong, exiting early"
    exit 1
)

if [ -e "$tmpfile" ]; then
    echo "Left behind: $tmpfile"
else
    echo "Cleaned up: $tmpfile"
fi
