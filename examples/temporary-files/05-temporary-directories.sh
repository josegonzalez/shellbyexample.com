#!/bin/sh
# When a script needs several related files, create a
# temporary directory instead of many temp files. Every
# file goes inside it, and one `rm -rf` cleans it all up.
#
# `mktemp -d` creates the directory. It accepts the same
# templates as temp files.

tmpdir=$(mktemp -d)
echo "Created temp dir: $tmpdir"

# Create files inside it with normal paths
echo "raw" >"$tmpdir/input.txt"
echo "done" >"$tmpdir/output.txt"
echo "Contents:"
ls "$tmpdir"

# One command removes the directory and everything in it
rm -rf "$tmpdir"

# With a template, like temp files
tmpdir=$(mktemp -d /tmp/myapp.XXXXXX)
echo "Templated temp dir: $tmpdir"
rm -rf "$tmpdir"
