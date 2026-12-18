#!/bin/sh
# Once a directory has something in it, `ls` shows
# what's inside. By default it prints names only: in
# columns when writing to a terminal, and one per line
# otherwise.

mkdir -p /tmp/listing/subdir
touch /tmp/listing/notes.txt /tmp/listing/run.sh
touch /tmp/listing/.config

echo "Plain ls:"
ls /tmp/listing

# `-1` forces one name per line, even in a terminal
echo "One per line:"
ls -1 /tmp/listing

# `-p` adds a trailing / to directories so you can tell
# them apart from files
echo "Directories marked with -p:"
ls -p /tmp/listing

# Names starting with a dot are hidden from plain `ls`.
# `-a` shows everything, including `.` (this directory)
# and `..` (its parent).
echo "Everything with -a:"
ls -a /tmp/listing

# `-A` shows hidden files but leaves out `.` and `..`,
# which is usually what you want in a script
echo "Almost everything with -A:"
ls -A /tmp/listing

# `-l` is the long format. Each line shows permissions,
# link count, owner, group, size in bytes, modification
# time, and name.
echo "Long format with -l:"
ls -l /tmp/listing
