#!/bin/sh
# The `dirname` command extracts the directory portion
# of a file path — everything before the last slash.
# This is one of the most common path operations in
# shell scripts.

path="/home/user/documents/report.txt"
echo "Full path: $path"
echo "Directory: $(dirname "$path")"

# You can nest `dirname` calls to traverse further
# up the directory tree. Each call strips one level.
echo ""
echo "Parent: $(dirname "$path")"
echo "Grandparent: $(dirname "$(dirname "$path")")"
echo "Great-grandparent: $(dirname "$(dirname "$(dirname "$path")")")"
