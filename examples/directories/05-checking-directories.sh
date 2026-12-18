#!/bin/sh
# Before working inside a directory, scripts usually
# check that it's there. The file-paths example covered
# the test operators; `-d` is the one for directories.
# It's true only for a directory, while `-e` is true for
# anything that exists, including a regular file.

mkdir -p /tmp/checks/full /tmp/checks/empty
touch /tmp/checks/full/item.txt
touch /tmp/checks/file.txt

for path in /tmp/checks/full /tmp/checks/file.txt /tmp/checks/missing; do
    if [ -d "$path" ]; then
        echo "$path: directory"
    elif [ -e "$path" ]; then
        echo "$path: exists, but not a directory"
    else
        echo "$path: does not exist"
    fi
done

# A directory is empty when `ls -A` prints nothing.
# Use `-A` rather than `-a`: `-a` always lists `.` and
# `..`, so its output is never empty.
is_empty_dir() {
    [ -d "$1" ] && [ -z "$(ls -A "$1")" ]
}

for dir in /tmp/checks/full /tmp/checks/empty; do
    if is_empty_dir "$dir"; then
        echo "$dir is empty"
    else
        echo "$dir has contents"
    fi
done
