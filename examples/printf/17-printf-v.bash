#!/bin/bash
# Bash's `printf` has a `-v` option that stores the result
# in a variable instead of printing it. This is a Bash
# feature and is not available in POSIX sh.
#
# It does the same job as `$(printf ...)`, but without
# starting a subshell, so it is faster inside loops. It
# also keeps trailing newlines, which command
# substitution removes.

printf -v filename 'backup-%03d.tar' 7
echo "Filename: $filename"

# Trailing newlines are kept.
printf -v with_newline 'Total: %d\n' 42
echo "Captured: [$with_newline]"

# In a loop, `-v` avoids one subshell per iteration.
for i in 1 2 3; do
    printf -v label 'item-%02d' "$i"
    echo "Label: $label"
done
