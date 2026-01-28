#!/bin/sh
# `realpath --relative-to` computes the relative path
# from one directory to another. This is useful for
# creating portable references between files that
# don't depend on absolute locations.

mkdir -p /tmp/project/src
mkdir -p /tmp/project/docs
touch /tmp/project/docs/guide.txt

echo "=== Relative path ==="
echo "From /tmp/project/src to /tmp/project/docs/guide.txt:"
realpath --relative-to=/tmp/project/src /tmp/project/docs/guide.txt

echo ""
echo "From /tmp/project to /tmp/project/docs/guide.txt:"
realpath --relative-to=/tmp/project /tmp/project/docs/guide.txt
