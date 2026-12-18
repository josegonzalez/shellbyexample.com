#!/bin/sh
# The ternary operator picks one of two values based on
# a condition, all inside one expression:
#
#   $((condition ? value_if_true : value_if_false))
#
# It is a compact replacement for an if/else that only
# sets a number.

a=10
b=20
max=$((a > b ? a : b))
min=$((a < b ? a : b))
echo "Max of $a and $b: $max"
echo "Min of $a and $b: $min"

# Absolute value: flip the sign only when negative.
offset=-7
echo "Absolute value of $offset: $((offset < 0 ? -offset : offset))"

# Ternaries can be chained to clamp a value into a range,
# like keeping a requested worker count between 1 and 8.
for requested in 0 4 20; do
    workers=$((requested < 1 ? 1 : requested > 8 ? 8 : requested))
    echo "Requested $requested workers, using $workers"
done
