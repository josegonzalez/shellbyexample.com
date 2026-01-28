#!/bin/sh
# Shell test operators let you check whether a path
# exists, what type it is, and what permissions it
# has. These are essential for writing robust scripts
# that handle missing or inaccessible files gracefully.

testpath="/tmp"
echo "Path checks for $testpath:"

# -e tests if the path exists at all
[ -e "$testpath" ] && echo "  Exists"

# -d tests if it's a directory
[ -d "$testpath" ] && echo "  Is a directory"

# -f tests if it's a regular file
[ -f "$testpath" ] && echo "  Is a regular file" || echo "  Not a regular file"

# -L tests if it's a symbolic link
[ -L "$testpath" ] && echo "  Is a symlink" || echo "  Not a symlink"

# -r, -w, -x test read, write, execute permissions
[ -r "$testpath" ] && echo "  Readable"
[ -w "$testpath" ] && echo "  Writable"
[ -x "$testpath" ] && echo "  Executable"
