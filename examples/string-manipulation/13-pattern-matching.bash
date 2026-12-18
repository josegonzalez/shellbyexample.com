#!/bin/bash
# The if-statements category showed that Bash's `[[ ]]`
# can match a string against a glob pattern with `==`.
# That gives you the same contains, starts with and ends
# with tests as the previous `case` example, but in a
# form you can use in any `if` or combine with `&&`.
#
# The pattern on the right must be left unquoted for
# `*` to act as a wildcard. Quote only the literal parts.
# Note: `[[ ]]` is a Bash feature.

filename="backup-2026.tar.gz"
echo "File: $filename"

if [[ "$filename" == backup-* ]]; then
    echo "  starts with 'backup-'"
fi

if [[ "$filename" == *.tar.gz ]]; then
    echo "  ends with '.tar.gz'"
fi

if [[ "$filename" == *2026* ]]; then
    echo "  contains '2026'"
fi

# Quoting the whole pattern turns off the wildcard, so
# this compares against the literal text `*.zip`
if [[ "$filename" != "*.zip" ]]; then
    echo "  is not literally '*.zip'"
fi
