#!/bin/bash
# Removing text from the ends is not always enough.
# Sometimes you need to replace text in the middle, such
# as turning spaces into underscores to make a safe file
# name.
#
# Bash provides `${var/pattern/replacement}` to replace
# the first match and `${var//pattern/replacement}` to
# replace every match. Note: substitution is a Bash
# feature and is not available in POSIX sh.

msg="hello world world"
echo "Original:      $msg"
echo "Replace first: ${msg/world/universe}"
echo "Replace all:   ${msg//world/universe}"

# Anchor the match to the start with `#` or the end
# with `%`, like the trimming operators
echo "At start:      ${msg/#hello/hi}"
echo "At end:        ${msg/%world/planet}"

# An empty replacement deletes the match
echo "Delete 'o':    ${msg//o/}"

# A practical case: make a title safe to use as a file
# name
title="Quarterly Report Final"
echo "File name: ${title// /_}.txt"
