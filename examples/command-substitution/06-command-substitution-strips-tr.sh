#!/bin/sh
# Command substitution strips trailing newlines from
# the output. This is usually what you want.
#
# To preserve trailing newlines, append a character
# and then remove it with parameter expansion.

# shellcheck disable=SC2116
output="$(echo "Hello")"
echo "Output: '$output'"

output="$(echo "Hello"; echo x)"
output="${output%x}"
echo "Preserved: '$output'"
