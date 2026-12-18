#!/bin/sh
# The operating system keeps a source of random bytes at
# `/dev/urandom`. Unlike `$RANDOM` and `awk`'s `rand()`,
# it needs no seed and its output cannot be predicted,
# so it is the right source when unpredictability
# matters.
#
# `/dev/urandom` is not in the POSIX standard, but it
# exists on Linux, macOS and the BSDs.
#
# Raw bytes are not readable, so use `od` (seen in the
# printf examples) to turn them into a number:
#
#   -An    don't print the byte offset
#   -N2    read only 2 bytes
#   -tu2   show them as an unsigned 2-byte integer
#
# `od` pads its output with spaces, which `tr -d ' '`
# removes. Two bytes give a number from 0 to 65535.
number=$(od -An -N2 -tu2 /dev/urandom | tr -d ' ')
echo "0 to 65535: $number"

# Reduce it to a range with `$(( ))`, just like with
# `$RANDOM`
echo "1 to 100:   $((number % 100 + 1))"

# Four bytes give 0 to 4294967295
big=$(od -An -N4 -tu4 /dev/urandom | tr -d ' ')
echo "0 to 4294967295: $big"

# Wrapping this in a function gives a portable
# replacement for the min-to-max formula
random_between() {
    value=$(od -An -N4 -tu4 /dev/urandom | tr -d ' ')
    echo $((value % ($2 - $1 + 1) + $1))
}

echo "Die roll:   $(random_between 1 6)"
echo "Percentage: $(random_between 0 100)%"
