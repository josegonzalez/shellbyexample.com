#!/bin/sh
# On Linux, `/dev/shm` is a filesystem stored in memory.
# Files there never touch the disk, which makes them fast
# for short-lived data that you read and write often.
#
# `/dev/shm` is Linux-specific, so check that it exists and
# fall back to the usual temp location otherwise.

if [ -d /dev/shm ]; then
    tmpdir=/dev/shm
else
    tmpdir=${TMPDIR:-/tmp}
fi

tmpfile=$(mktemp "$tmpdir/myapp.XXXXXX")
echo "Temp file: $tmpfile"
rm "$tmpfile"
