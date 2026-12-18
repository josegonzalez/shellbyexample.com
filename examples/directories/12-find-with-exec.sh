#!/bin/sh
# Finding files is often only the first step. `-exec`
# runs a command on every match. `{}` is replaced with
# the path, and `\;` marks the end of the command. The
# backslash stops the shell from treating `;` as its
# own command separator.

mkdir -p /tmp/notes/work /tmp/backup
echo "buy milk" >/tmp/notes/todo.txt
{
    echo "standup at 9"
    echo "review at 2"
} >/tmp/notes/work/meetings.txt

# Count the lines in each note
echo "Line counts:"
find /tmp/notes -name "*.txt" -exec wc -l {} \; | sort

# Copy every note into one backup directory
find /tmp/notes -name "*.txt" -exec cp {} /tmp/backup/ \;
echo "Backed up:"
ls /tmp/backup

# Ending with `+` instead of `\;` passes all the paths
# to a single run of the command, which is faster for
# large trees. Here `wc` also prints a total.
echo "One wc for all files:"
find /tmp/notes -name "*.txt" -exec wc -l {} +
