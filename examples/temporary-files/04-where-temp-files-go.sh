#!/bin/sh
# Without a template, `mktemp` creates files in `/tmp`, or
# in the directory named by the `TMPDIR` environment
# variable when it's set. Some systems set `TMPDIR` to a
# per-user directory, as macOS does.
#
# Once you pass a template, the template decides the
# directory and `TMPDIR` is not applied. To keep both a
# custom prefix and respect `TMPDIR`, build the path
# yourself with `${TMPDIR:-/tmp}`, which falls back to
# `/tmp` when `TMPDIR` is unset.

echo "TMPDIR is: ${TMPDIR:-unset}"

tmpfile=$(mktemp "${TMPDIR:-/tmp}/myapp.XXXXXX")
echo "Default location: $tmpfile"
rm "$tmpfile"

# Point TMPDIR somewhere else and the same line follows it
mkdir /tmp/scratch
TMPDIR=/tmp/scratch
tmpfile=$(mktemp "${TMPDIR:-/tmp}/myapp.XXXXXX")
echo "With TMPDIR=/tmp/scratch: $tmpfile"
rm "$tmpfile"
rmdir /tmp/scratch
