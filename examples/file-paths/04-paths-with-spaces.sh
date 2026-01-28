#!/bin/sh
# Paths with spaces require proper quoting. Without
# quotes, the shell splits the path at each space,
# treating each word as a separate argument.

spacepath="/home/user/my documents/my file.txt"

# With proper quoting, dirname and basename handle
# spaces correctly.
echo "=== Quoted (correct) ==="
echo "Directory: $(dirname "$spacepath")"
echo "Filename:  $(basename "$spacepath")"

# Always quote variables that hold paths. This is
# especially important in loops and conditionals
# where unquoted paths cause subtle bugs.
dir="$(dirname "$spacepath")"
file="$(basename "$spacepath")"
echo ""
echo "=== Stored in variables ==="
echo "Dir:  $dir"
echo "File: $file"
echo "Reassembled: $dir/$file"
