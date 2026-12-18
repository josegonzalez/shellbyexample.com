#!/bin/sh
# Changing a file's extension is a common operation
# when converting between file formats. Parameter
# expansion makes this a one-liner.

change_ext() {
    echo "${1%.*}.$2"
}

echo "=== Simple extension changes ==="
echo "file.txt  -> $(change_ext "file.txt" "md")"
echo "photo.jpg -> $(change_ext "photo.jpg" "png")"
echo "data.csv  -> $(change_ext "data.csv" "json")"

# For double extensions like .tar.gz, the default
# behavior only replaces the last extension.
echo ""
echo "=== Double extensions ==="
echo "archive.tar.gz -> $(change_ext "archive.tar.gz" "bz2")"

# To replace the full double extension, use %% to
# strip from the first dot instead.
change_full_ext() {
    echo "${1%%.*}.$2"
}

echo "archive.tar.gz -> $(change_full_ext "archive.tar.gz" "zip")"
