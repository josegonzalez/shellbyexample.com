#!/bin/sh
# Logical operators combine comparisons into a single
# answer: `&&` (and), `||` (or) and `!` (not). Like
# comparisons, they produce 1 for true and 0 for false.
#
# Any non-zero number counts as true, and 0 counts as
# false.

echo "1 && 1 = $((1 && 1))"
echo "1 && 0 = $((1 && 0))"
echo "0 || 1 = $((0 || 1))"
echo "!0     = $((!0))"
echo "!5     = $((!5))"

# The common use is a range check. Checking that a
# number is between two bounds needs both comparisons
# to be true.
for choice in 0 4 11; do
    valid=$((choice >= 1 && choice <= 10))
    echo "Choice $choice valid (1-10): $valid"
done

# `||` is true when either side is true, which suits
# "outside the range" checks.
temp=-5
echo "Temperature $temp is extreme: $((temp < 0 || temp > 35))"

# `!` flips a flag.
is_ready=0
echo "Still waiting: $((!is_ready))"
