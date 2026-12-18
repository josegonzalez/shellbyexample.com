#!/bin/sh
# Not every filter needs a loop. Unix ships with filters
# for the common jobs, and `sort` is one of the most
# useful: it reads every line, then writes them back in
# order.

# By default `sort` orders lines alphabetically
echo "=== Alphabetical ==="
printf 'cherry\napple\nbanana\n' | sort

# `-r` reverses the order
echo "=== Reversed ==="
printf 'cherry\napple\nbanana\n' | sort -r

# Alphabetical order compares characters, so "10" comes
# before "9". `-n` compares the lines as numbers instead.
echo "=== Text order ==="
printf '9\n10\n2\n' | sort
echo "=== Numeric order (-n) ==="
printf '9\n10\n2\n' | sort -n

# `-u` drops duplicate lines after sorting
echo "=== Unique (-u) ==="
printf 'red\nblue\nred\ngreen\nblue\n' | sort -u

# `-t` sets the field separator and `-k` picks the field
# to sort by. `-k2n` sorts by the second field as a number.
echo "=== By the age column (-t, -k2n) ==="
printf 'alice,30\nbob,25\ncarol,35\n' | sort -t, -k2n
