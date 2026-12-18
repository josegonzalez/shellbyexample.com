#!/bin/bash
# Process substitution runs a command and makes its output
# look like a file. `<(command)` expands to a path that
# reads the command's output, and `>(command)` expands to a
# path that writes to the command's input.
#
# This helps with commands that only accept file names,
# like `diff`, without creating temporary files by hand.
# It also avoids the piped `while` loop problem: with
# `< <(command)` the loop runs in the main shell, so its
# variables survive.
#
# Process substitution is a Bash feature and is not
# available in POSIX sh.

echo "=== Compare two command outputs ==="
diff <(printf 'apple\nbanana\n') <(printf 'apple\ncherry\n')

echo "=== Feed a loop without a pipe ==="
count=0
while read -r fruit; do
    echo "Read: $fruit"
    count=$((count + 1))
done < <(printf 'apple\nbanana\ncherry\n')
echo "Counted $count fruits"

echo "=== Write to a command as if it were a file ==="
printf 'cherry\napple\nbanana\n' > >(sort >/tmp/sorted.txt)
# $! holds the PID of the process substitution
wait $!
cat /tmp/sorted.txt
rm /tmp/sorted.txt
