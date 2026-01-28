#!/bin/sh
# File descriptors let you open a file once and write
# to it multiple times without repeated redirection.
# This is useful when writing to several files from
# different points in a script.

# Open FD 3 for writing, write to it, then close it
exec 3>/tmp/fd-write.txt
echo "First line" >&3
echo "Second line" >&3
exec 3>&-
echo "=== Write via FD ==="
cat /tmp/fd-write.txt

# Open FD 4 for appending
exec 4>>/tmp/fd-write.txt
echo "Appended line" >&4
exec 4>&-
echo ""
echo "=== After append via FD ==="
cat /tmp/fd-write.txt

# Writing to multiple files simultaneously by
# using different file descriptors
exec 3>/tmp/output-a.txt
exec 4>/tmp/output-b.txt
echo "Goes to A" >&3
echo "Goes to B" >&4
echo "Also to A" >&3
exec 3>&-
exec 4>&-
echo ""
echo "=== File A ==="
cat /tmp/output-a.txt
echo ""
echo "=== File B ==="
cat /tmp/output-b.txt
