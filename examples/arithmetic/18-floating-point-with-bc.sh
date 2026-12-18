#!/bin/sh
# Since `$(( ))` only handles integers, real decimal
# math needs an external tool. `bc` is a calculator that
# reads an expression on standard input and prints the
# result. It is part of POSIX.

echo "Integer math: 10 / 3 = $((10 / 3))"
echo "With bc:      10 / 3 = $(echo "10 / 3" | bc)"

# By default `bc` also drops the decimals. Set `scale`
# to the number of digits you want after the point.
echo "scale=2:      10 / 3 = $(echo "scale=2; 10 / 3" | bc)"

# `bc` accepts decimal input and has functions like
# `sqrt`.
echo "5.5 + 3.2 = $(echo "5.5 + 3.2" | bc)"
echo "sqrt(2)   = $(echo "scale=4; sqrt(2)" | bc)"

# Shell variables can be passed in like any other text.
distance=42.195
hours=3.5
speed=$(echo "scale=2; $distance / $hours" | bc)
echo "Average speed: $speed km/h"
