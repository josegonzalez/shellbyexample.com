#!/bin/sh
# Plain `mkdir` only creates the last directory in a
# path. If any parent directory is missing, it fails.

if ! mkdir /tmp/project/src/lib 2>/dev/null; then
    echo "mkdir failed: /tmp/project/src does not exist yet"
fi

# The `-p` flag creates every missing parent along the
# way.
mkdir -p /tmp/project/src/lib
echo "Created with -p:"
ls -d /tmp/project/src/lib

# `-p` also makes `mkdir` safe to run more than once.
# Plain `mkdir` fails if the directory already exists,
# while `mkdir -p` succeeds quietly. That makes
# `mkdir -p` the usual way to say "make sure this
# directory exists" without checking first.
if ! mkdir /tmp/project 2>/dev/null; then
    echo "mkdir failed: /tmp/project already exists"
fi

if mkdir -p /tmp/project; then
    echo "mkdir -p succeeded: nothing to do"
fi

# `-m` sets the permissions when the directory is
# created. 700 means only the owner can read, write, or
# enter it, which suits private data.
mkdir -m 700 /tmp/private
echo "Private directory:"
ls -ld /tmp/private
