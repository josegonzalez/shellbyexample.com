#!/bin/bash
# You saw `(( ))` in if statements. It works there
# because `(( ))` sets an exit status: 0 (success) when
# the expression is non-zero, and 1 (failure) when the
# expression is 0. That makes it a natural condition for
# `if` and `while` without the `-lt`/`-gt` operators of
# `[ ]`.

remaining=3
while ((remaining > 0)); do
    echo "Attempts remaining: $remaining"
    ((remaining--))
done

# The same rule has a catch. An expression that evaluates
# to 0 "fails", even when it is just an update. Here
# `count++` returns the old value, 0, so the command
# reports failure.
count=0
((count++))
echo "Exit status of ((count++)) when count was 0: $?"
echo "count is now: $count"

# Under `set -e` that failure would end the script. Use
# a pre-increment or an assignment so the result is
# never 0, or append `|| true`.
count=0
((++count))
echo "Exit status of ((++count)): $?"
count=0
count=$((count + 1))
echo "Exit status of count=\$((count + 1)): $?"
