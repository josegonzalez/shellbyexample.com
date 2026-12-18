#!/bin/sh
# A format string can contain any number of placeholders.
# `printf` fills them from left to right with the
# arguments, in order. Each placeholder can use its own
# specifier, width and precision.
#
# Keeping the layout in one format string and the values
# in arguments is easier to read than building the line
# up with several `echo` calls.

name="Alice"
age=30
balance="1520.5"

printf '%s is %d years old\n' "$name" "$age"
printf '%s has $%.2f in the bank\n' "$name" "$balance"

# The order of the arguments must match the order of the
# placeholders. Swapping them puts each value in the
# wrong place, and here `%d` gets a non-number. The
# error message is hidden with `2>/dev/null`.
printf '%s is %d years old\n' "$age" "$name" 2>/dev/null
echo "Exit status: $?"

# Arguments can be any shell expansion, including
# variables, arithmetic and command substitution.
width=8
height=3
printf '%d x %d = %d\n' "$width" "$height" $((width * height))
