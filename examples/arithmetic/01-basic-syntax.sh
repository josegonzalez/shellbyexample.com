#!/bin/sh
# The shell does integer math with arithmetic expansion,
# written as `$(( expression ))`. The shell evaluates the
# expression inside the double parentheses and replaces
# the whole thing with the result.
#
# You've already seen this in while loops, where
# `i=$((i + 1))` moved a counter forward. This example
# looks at the syntax on its own.
#
# The basic operators are `+`, `-`, `*`, `/` and `%`
# (remainder). Spaces inside the parentheses are optional
# but make expressions easier to read.

echo "Addition:       5 + 3 = $((5 + 3))"
echo "Subtraction:   10 - 4 = $((10 - 4))"
echo "Multiplication: 6 * 7 = $((6 * 7))"
echo "Division:      20 / 4 = $((20 / 4))"
echo "Remainder:     17 % 5 = $((17 % 5))"

# The result is just text, so it can go anywhere a word
# can: in an echo, a variable assignment, or an argument.
total=$((2 + 2))
echo "Stored in a variable: $total"
