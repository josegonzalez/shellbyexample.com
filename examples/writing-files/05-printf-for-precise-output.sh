#!/bin/sh
# `printf` gives you more control over file output
# than `echo`. It doesn't add a trailing newline by
# default, and it supports format strings for precise
# formatting.

# Write without a trailing newline
printf "no newline" >/tmp/precise.txt
printf " — continued\n" >>/tmp/precise.txt
echo "=== No trailing newline ==="
cat /tmp/precise.txt

# Format strings for structured output
printf "%-10s %5d\n" "apples" 42 >/tmp/table.txt
printf "%-10s %5d\n" "oranges" 7 >>/tmp/table.txt
printf "%-10s %5d\n" "bananas" 123 >>/tmp/table.txt
echo ""
echo "=== Formatted table ==="
cat /tmp/table.txt

# printf is safer than echo for arbitrary data
# because echo may interpret backslashes differently
# across systems.
printf '%s\n' 'Line with \n literal backslash-n' >/tmp/safe.txt
echo ""
echo "=== Safe output ==="
cat /tmp/safe.txt
