#!/bin/sh
# Most arithmetic in scripts updates a value that is
# already there: bumping a counter, adding to a total,
# or counting down retries.
#
# The plain way is to compute a new value and assign it
# back to the same variable.

count=0
count=$((count + 1))
echo "After count + 1: $count"

# POSIX arithmetic also has assignment operators that
# update the variable in place: `+=`, `-=`, `*=`, `/=`
# and `%=`. The expansion still produces the new value,
# so you can print it at the same time.
score=10
echo "score += 5: $((score += 5))"
echo "score -= 3: $((score -= 3))"
echo "score *= 2: $((score *= 2))"
echo "Final score: $score"

# When you only want the side effect and not the output,
# pass the expansion to the `:` command, which does
# nothing with its arguments.
retries=3
: $((retries -= 1))
echo "Retries left: $retries"

# A running total in a loop is the classic use.
total=0
for size in 120 45 300 15; do
    total=$((total + size))
done
echo "Total size: ${total} KB"
