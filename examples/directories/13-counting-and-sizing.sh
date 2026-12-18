#!/bin/sh
# Counting files and measuring disk usage answer
# questions like "how many uploads are there?" and
# "what is filling the disk?".
#
# `head -c` writes a set number of bytes, which gives
# us files of a known size.

mkdir -p /tmp/uploads/images /tmp/uploads/docs
head -c 40000 /dev/zero >/tmp/uploads/images/photo.jpg
head -c 20000 /dev/zero >/tmp/uploads/images/icon.png
head -c 8000 /dev/zero >/tmp/uploads/docs/report.pdf
touch /tmp/uploads/.index

# `find -type f | wc -l` counts files at any depth.
# `ls | wc -l` is a common shortcut, but it only sees
# the top level, counts directories, and skips hidden
# files.
echo "Files (find): $(find /tmp/uploads -type f | wc -l)"
echo "Entries (ls): $(ls /tmp/uploads | wc -l)"

# `du` reports disk usage. `-h` prints human-readable
# sizes. Without `-s`, it lists every subdirectory.
echo "Per directory:"
du -h /tmp/uploads | sort -k2

# `-s` prints a single total. Sizes are counted in
# disk blocks, so a file never uses less than one block
# (usually 4K), however small it is.
echo "Total:"
du -sh /tmp/uploads
