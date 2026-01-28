#!/bin/sh
# The `basename` command extracts the filename portion
# of a path — everything after the last slash. It is
# the complement of `dirname`.

path="/home/user/documents/report.txt"
echo "Full path: $path"
echo "Filename: $(basename "$path")"

# basename works with directories too — it returns
# the last component regardless.
dirpath="/usr/local/bin"
echo ""
echo "Directory path: $dirpath"
echo "Last component: $(basename "$dirpath")"
