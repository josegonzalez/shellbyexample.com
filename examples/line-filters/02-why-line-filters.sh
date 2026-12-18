#!/bin/sh
# Why write filters? Because a filter doesn't care where
# its input comes from. The same loop can read a file, the
# output of another command, or a pipe from another
# filter, so a few small tools chained with `|` can do the
# work of one big program.
#
# Here is one filter, used three different ways.

mkdir -p /tmp/filters-demo
printf 'alpha\nbeta\n' >/tmp/filters-demo/names.txt
touch /tmp/filters-demo/report.txt /tmp/filters-demo/notes.txt

# Read from a file with `<`
echo "=== From a file ==="
while IFS= read -r line; do
    printf '  [%s]\n' "$line"
done </tmp/filters-demo/names.txt

# Read the output of a command with `|`
echo "=== From a command ==="
ls /tmp/filters-demo | while IFS= read -r line; do
    printf '  [%s]\n' "$line"
done

# Read the output of another filter. `grep` keeps only
# the names that start with `n`, then our loop formats
# what is left.
echo "=== From another filter ==="
ls /tmp/filters-demo | grep '^n' | while IFS= read -r line; do
    printf '  [%s]\n' "$line"
done

rm -r /tmp/filters-demo
