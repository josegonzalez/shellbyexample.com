#!/bin/sh
# `ls` and globs only look one level deep. `find` walks
# a directory and everything beneath it, which makes it
# the tool for "every file under here" questions. Its
# output order isn't guaranteed, so pipe it through
# `sort` when order matters.

mkdir -p /tmp/site/css /tmp/site/blog/2024
touch /tmp/site/index.html /tmp/site/css/style.css
touch /tmp/site/blog/post.html /tmp/site/blog/2024/recap.html

echo "A glob only sees the top level:"
for entry in /tmp/site/*; do
    echo "  $entry"
done

echo "find sees everything:"
find /tmp/site | sort

# `-type f` matches regular files and `-type d`
# matches directories
echo "Only files:"
find /tmp/site -type f | sort

echo "Only directories:"
find /tmp/site -type d | sort

# `-name` matches names against a glob pattern. Quote
# the pattern so the shell passes it to `find` instead
# of expanding it itself.
echo "Only .html files:"
find /tmp/site -name "*.html" | sort
