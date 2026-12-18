#!/bin/sh
# Temp files often hold sensitive data such as passwords,
# tokens, or user input. `mktemp` creates files that only
# their owner can read or write (`-rw-------`), so other
# users on the machine can't read them.
#
# Compare that with a file created by a plain redirect,
# which gets its permissions from your `umask` and is
# usually readable by everyone.

plain=/tmp/plain.txt
echo "secret" >"$plain"
echo "Redirect:  $(ls -l "$plain" | cut -c1-10)"

tmpfile=$(mktemp)
echo "secret" >"$tmpfile"
echo "mktemp:    $(ls -l "$tmpfile" | cut -c1-10)"

# Temp directories are private too
tmpdir=$(mktemp -d)
echo "mktemp -d: $(ls -ld "$tmpdir" | cut -c1-10)"

rm "$plain" "$tmpfile"
rmdir "$tmpdir"
