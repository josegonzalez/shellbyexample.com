#!/bin/sh
# Why not just pick a name like `/tmp/myapp.txt`? Every
# run of your script, and any other script that picks the
# same name, would share that one file. Two runs at the
# same time overwrite each other's data.
#
# Adding the process ID (`/tmp/myapp.$$`) avoids clashes
# between runs, but the name is still predictable. Another
# user can create that path first, for example as a link
# to one of your files, and your script will write
# wherever it points.
#
# `mktemp` solves both problems. It picks a name that
# doesn't exist yet, creates the file in the same step,
# and makes it readable only by you.

# Two runs sharing a fixed name clobber each other
echo "run 1 data" >/tmp/myapp.txt
echo "run 2 data" >/tmp/myapp.txt
echo "Fixed name holds: $(cat /tmp/myapp.txt)"
rm /tmp/myapp.txt

# With mktemp, each run gets its own file
run1=$(mktemp)
run2=$(mktemp)
echo "run 1 data" >"$run1"
echo "run 2 data" >"$run2"
echo "Run 1 file $run1 holds: $(cat "$run1")"
echo "Run 2 file $run2 holds: $(cat "$run2")"
rm "$run1" "$run2"
