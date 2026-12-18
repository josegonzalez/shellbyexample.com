#!/bin/sh
# Arithmetic expressions can compare numbers with `<`,
# `>`, `<=`, `>=`, `==` and `!=`. A comparison produces
# a number: 1 when it is true and 0 when it is false.
#
# This is the opposite of exit codes, where 0 means
# success. Inside `$(( ))` you are doing math, and in
# math 1 is true.

used=5
limit=10
echo "used=$used, limit=$limit"
echo "  used <  limit: $((used < limit))"
echo "  used >  limit: $((used > limit))"
echo "  used == limit: $((used == limit))"
echo "  used != limit: $((used != limit))"
echo "  used <= limit: $((used <= limit))"
echo "  used >= limit: $((used >= limit))"

# Because the result is a number, you can store it as a
# flag and test it later with `[ ]`.
over_limit=$((used > limit))
if [ "$over_limit" -eq 1 ]; then
    echo "Over the limit"
else
    echo "Within the limit"
fi

# Since true is 1, adding comparisons counts how many
# of them are true.
a=3
b=8
c=12
echo "Values over 5: $(((a > 5) + (b > 5) + (c > 5)))"
