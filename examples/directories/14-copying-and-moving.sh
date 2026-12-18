#!/bin/sh
# `cp` needs `-r` (recursive) to copy a directory and
# everything in it. Watch the destination: if it doesn't
# exist, `cp` creates it as the copy. If it already
# exists, the source is copied inside it.

mkdir -p /tmp/site
echo "home" >/tmp/site/index.html

cp -r /tmp/site /tmp/site-copy
echo "Destination did not exist:"
find /tmp/site-copy | sort

cp -r /tmp/site /tmp/site-copy
echo "Destination already existed:"
find /tmp/site-copy | sort

# `mv` follows the same rule. A new name renames the
# directory, while an existing directory receives it.
mv /tmp/site-copy /tmp/site-old
echo "Renamed:"
ls -d /tmp/site-old

mkdir /tmp/archive
mv /tmp/site-old /tmp/archive
echo "Moved into an existing directory:"
find /tmp/archive | sort

# `cp -r` gives the copies new timestamps. `cp -a`
# copies recursively and also keeps permissions,
# ownership, and timestamps, which is what you want for
# backups.
cp -a /tmp/site /tmp/site-backup
echo "Backup made with cp -a:"
find /tmp/site-backup | sort
