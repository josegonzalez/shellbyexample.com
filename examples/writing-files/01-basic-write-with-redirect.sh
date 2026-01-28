#!/bin/sh
# The `>` operator redirects output to a file, creating
# the file if it doesn't exist. If the file already
# exists, `>` overwrites it completely — so be careful
# with files you want to keep.

# Write a single line to a file
echo "Hello, World!" >/tmp/output.txt
echo "=== Created file ==="
cat /tmp/output.txt

# Overwriting replaces the entire file — the old
# content is gone, not appended to.
echo "First version" >/tmp/output.txt
echo "Second version" >/tmp/output.txt
echo ""
echo "=== After overwrite ==="
cat /tmp/output.txt

# Any command's output can be redirected, not just echo
date >/tmp/timestamp.txt
echo ""
echo "=== Command output to file ==="
cat /tmp/timestamp.txt
