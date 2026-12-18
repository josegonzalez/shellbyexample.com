#!/bin/sh
# Why do we need special syntax for math? Because every
# shell variable holds a string. Writing `$a+$b` just
# glues two strings together with a `+` between them.
# The shell never treats it as addition.
#
# Arithmetic expansion is how you tell the shell "treat
# this as numbers". Anything that counts, sums, or
# measures in a script, like files processed, retries
# left, or bytes copied, goes through `$(( ))`.

apples=5
oranges=3

# Without arithmetic expansion: string concatenation
total=$apples+$oranges
echo "Without \$(( )): $total"

# With arithmetic expansion: real addition
total=$((apples + oranges))
echo "With \$(( )):    $total"

# A practical case: adding up counts from several places
# to report a single number.
logs=12
configs=4
scripts=7
echo "Files to back up: $((logs + configs + scripts))"
