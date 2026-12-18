#!/bin/sh
# A directory is a container that holds files and other
# directories. The three commands you'll reach for first
# are `mkdir` to create one, `ls` to look at it, and
# `rmdir` to remove an empty one.

# Create a directory
mkdir /tmp/mydir
echo "Created /tmp/mydir"

# `ls -d` lists the directory itself rather than
# what's inside it
ls -d /tmp/mydir

# Remove it again. `rmdir` only works on empty
# directories, which makes it a safe way to clean up.
rmdir /tmp/mydir
echo "Removed /tmp/mydir"

echo "Contents of /tmp: [$(ls /tmp)]"
