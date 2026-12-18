#!/bin/bash
# Sometimes a script needs a number it cannot predict
# ahead of time. Bash provides one through the special
# variable `$RANDOM`. Every time you expand it, Bash hands
# back a new integer between 0 and 32767.
#
# Note: `$RANDOM` is a Bash feature (ksh and zsh have it
# too). It is not part of POSIX sh, and later examples
# show portable ways to get random numbers.

echo "A random number: $RANDOM"

# Each expansion produces a different value
echo "Another one:     $RANDOM"
echo "And another:     $RANDOM"

# To use the same number more than once, save it in a
# variable first
number=$RANDOM
echo "Saved number:    $number"
echo "Still the same:  $number"
