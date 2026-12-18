#!/bin/sh
# By default, new files get permissions based on the
# current `umask`. You can use a subshell with a
# custom umask to create files with specific
# permissions — without affecting the rest of the
# script.

# Default permissions (typically 644)
echo "public" >/tmp/default-perms.txt
echo "=== Default permissions ==="
ls -l /tmp/default-perms.txt | awk '{print $1}'

# Restrictive permissions (600) via umask in subshell
(
    umask 077
    echo "secret" >/tmp/restricted.txt
)
echo ""
echo "=== Restrictive permissions ==="
ls -l /tmp/restricted.txt | awk '{print $1}'

# The parent shell's umask is unchanged
echo ""
echo "=== Parent umask unchanged ==="
echo "still public" >/tmp/another.txt
ls -l /tmp/another.txt | awk '{print $1}'
