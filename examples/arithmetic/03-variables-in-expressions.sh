#!/bin/sh
# Inside `$(( ))`, you can refer to a variable by its
# bare name. The shell already knows that words in an
# arithmetic expression are variables, so the `$` is
# optional. Both forms below give the same result.

width=10
height=3

echo "Bare names:  $((width * height))"
# shellcheck disable=SC2004
echo "With \$:      $(($width * $height))"

# Bare names are the usual style. They are shorter, and
# they behave better when a variable is empty: an empty
# or unset variable counts as 0 instead of leaving a gap
# that turns into a syntax error.
unset missing
# shellcheck disable=SC2154
echo "Unset variable counts as 0: $((missing + 5))"

# Negative numbers work the way you'd expect, both as
# values and as results.
balance=-20
deposit=15
echo "Balance after deposit: $((balance + deposit))"
echo "Negated: $((-balance))"
