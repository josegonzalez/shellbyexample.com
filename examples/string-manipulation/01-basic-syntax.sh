#!/bin/sh
# The shell has a built-in way to work with strings
# called parameter expansion. You've been using its
# simplest form all along: `$name` expands to the value
# stored in `name`.
#
# The longer form `${name}` does the same thing, but the
# braces mark exactly where the variable name ends. They
# are also where every string operation in this category
# lives. The first one is `${#name}`, which expands to the
# number of characters in the value.

greeting="Hello, World!"

echo "Value:  $greeting"
echo "Braced: ${greeting}"
echo "Length: ${#greeting}"

# Joining strings needs no operator. Put them next to
# each other and the shell glues them together.
first="Shell"
second="Example"
echo "Joined: $first by $second"

# Braces matter when text follows the variable directly.
# Without them, the shell looks for a variable named
# `name_backup`, which doesn't exist, and expands to an
# empty string.
name="report"
echo "Without braces: $name_backup.txt"
echo "With braces:    ${name}_backup.txt"
