#!/bin/sh
# The mirror image of `#` and `##` works on the end of
# the string. `${var%pattern}` removes the shortest match
# from the end, and `${var%%pattern}` removes the longest.
#
# An easy way to remember which is which: on a US
# keyboard, `#` sits left of `$` and trims the left side,
# while `%` sits right of `$` and trims the right side.

archive="document.backup.tar.gz"
echo "File: $archive"

# Remove a fixed suffix
echo "Without .gz:        ${archive%.gz}"

# `.*` matches a dot and everything after it. `%` stops
# at the last dot, `%%` keeps going back to the first.
echo "Shortest .* (%):    ${archive%.*}"
echo "Longest  .* (%%):   ${archive%%.*}"

# Combine with `##` from the previous example to get the
# last extension only
echo "Last extension:     ${archive##*.}"

# Finish the key=value example: the key is everything
# before the first `=`
setting="timeout=30"
echo "Key: ${setting%%=*}, Value: ${setting#*=}"

# The file-paths category uses these same operators to
# split a path into its directory and file name.
