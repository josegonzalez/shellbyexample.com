#!/bin/sh
# POSIX sh has no `$RANDOM`, but `awk` is part of POSIX
# and has a `rand()` function. It returns a fraction from
# 0 up to (but not including) 1.
#
# Call `srand()` first to seed the generator. Without
# it, `awk` returns the same sequence on every run.

awk 'BEGIN { srand(); print "A fraction:", rand() }'

# Multiply the fraction and drop the decimals with
# `int()` to get a whole number. This is the same
# min-to-max formula as the previous example. Use `-v`
# to pass shell values into awk.
awk -v min=1 -v max=6 'BEGIN {
    srand()
    print "Die roll:", int(rand() * (max - min + 1)) + min
}'

# Capture the result in a shell variable like any other
# command output
number=$(awk 'BEGIN { srand(); print int(rand() * 100) + 1 }')
echo "1 to 100: $number"

# `srand()` with no argument seeds from the current time
# in seconds, so two awk commands run in the same second
# print the same numbers. When you need several numbers,
# generate them all in one awk command.
awk 'BEGIN {
    srand()
    printf "Five rolls:"
    for (i = 1; i <= 5; i++) printf " %d", int(rand() * 6) + 1
    print ""
}'

# Passing a number to `srand()` gives a fixed seed: the
# same sequence on every run, which is handy for tests.
awk 'BEGIN { srand(42); print "Seed 42:", int(rand() * 100), int(rand() * 100) }'
awk 'BEGIN { srand(42); print "Seed 42:", int(rand() * 100), int(rand() * 100) }'
