#!/bin/sh
# `uniq` removes repeated lines, but only when the repeats
# are next to each other. That is why it is almost always
# used right after `sort`, which puts equal lines together.

# On unsorted input, the second "red" is not next to the
# first, so it is kept.
echo "=== uniq on unsorted input ==="
printf 'red\nblue\nred\n' | uniq

# Sorting first groups the duplicates so `uniq` can remove
# them.
echo "=== sort | uniq ==="
printf 'red\nblue\nred\n' | sort | uniq

# `-c` prefixes each line with how many times it appeared
echo "=== Count with uniq -c ==="
printf 'red\nblue\nred\ngreen\nred\nblue\n' | sort | uniq -c

# Sorting the counts with `sort -rn` puts the most common
# line first. This "frequency count" pipeline is one of
# the most useful in the shell.
echo "=== Most common first ==="
printf 'red\nblue\nred\ngreen\nred\nblue\n' | sort | uniq -c | sort -rn
