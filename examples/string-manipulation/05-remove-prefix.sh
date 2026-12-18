#!/bin/sh
# Most strings you handle in scripts have structure:
# paths, file names, URLs, `key=value` pairs. Often you
# want to cut off a known part from the front.
#
# `${var#pattern}` removes the shortest match of a glob
# pattern from the start of the value. `${var##pattern}`
# removes the longest match. The patterns are the same
# globs you use in `case` statements, such as `*`.
#
# Both forms are POSIX and leave the original variable
# unchanged.

url="https://example.com/docs/index.html"
echo "URL: $url"

# Remove a fixed prefix
echo "Without scheme: ${url#https://}"

# With a wildcard, shortest vs longest makes a difference.
# `*/` matches up to a slash: `#` stops at the first one,
# `##` keeps going to the last one. The first slash is
# inside `https://`, so `#` removes only `https:/`.
echo "Shortest */ (#):  ${url#*/}"
echo "Longest  */ (##): ${url##*/}"

# A practical case: read the value from a key=value
# setting by removing everything up to the first `=`
setting="timeout=30"
echo "Setting: $setting"
echo "Value:   ${setting#*=}"
