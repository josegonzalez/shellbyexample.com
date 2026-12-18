#!/bin/sh
# Shuffling puts lines in a random order, for example to
# randomize a playlist or the order of test runs. POSIX
# has no shuffle command, but one can be built from the
# line filters seen earlier in three steps:
#
# 1. Decorate: awk puts a random number in front of each
#    line, separated by a tab
# 2. Sort: `sort -n` orders the lines by that number
# 3. Undecorate: `cut -f2-` removes the number again

# Step 1 on its own, to show the random keys
echo "Decorated:"
printf '%s\n' Alice Bob Carol Dave Eve |
    awk 'BEGIN { srand() } { print rand() "\t" $0 }'

# All three steps together
echo "Shuffled:"
printf '%s\n' Alice Bob Carol Dave Eve |
    awk 'BEGIN { srand() } { print rand() "\t" $0 }' |
    sort -n |
    cut -f2-

# Taking the first lines of a shuffle picks several
# items without repeats
echo "Two winners:"
printf '%s\n' Alice Bob Carol Dave Eve |
    awk 'BEGIN { srand() } { print rand() "\t" $0 }' |
    sort -n |
    cut -f2- |
    head -n 2
