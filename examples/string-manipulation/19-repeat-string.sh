#!/bin/sh
# Sometimes you need the same text several times, such as
# a line of dashes under a heading. The shell has no
# repeat operator, so a small function builds the string
# by joining it onto itself in a loop.
#
# This uses the concatenation from the first example, a
# `while` loop and arithmetic to count.

repeat() {
    text="$1"
    count="$2"
    result=""
    i=0
    while [ "$i" -lt "$count" ]; do
        result="$result$text"
        i=$((i + 1))
    done
    echo "$result"
}

echo "Dashes: $(repeat '-' 20)"
echo "Pattern: $(repeat 'ab' 5)"

# A practical case: underline a heading to its exact
# length using `${#var}`
heading="String Manipulation"
echo "$heading"
repeat '=' "${#heading}"
