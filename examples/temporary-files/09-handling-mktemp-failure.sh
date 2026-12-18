#!/bin/sh
# `mktemp` can fail: the disk is full, the directory in the
# template doesn't exist, or you can't write there. If you
# don't check, the variable is empty and the rest of the
# script runs with a blank path.
#
# An assignment from command substitution has the exit
# status of the command, so you can test it directly.
# The directory in these templates doesn't exist, so
# `mktemp` fails. We hide its error to print our own.

if tmpfile=$(mktemp /tmp/missing/myapp.XXXXXX 2>/dev/null); then
    echo "Created: $tmpfile"
else
    echo "Could not create temp file"
fi

# The usual pattern is to stop right away with `|| exit 1`
(
    tmpfile=$(mktemp /tmp/missing/myapp.XXXXXX 2>/dev/null) || exit 1
    echo "Using $tmpfile"
)
echo "Exit status: $?"
