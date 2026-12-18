#!/bin/sh
# Many systems have `shuf`, which does the shuffling from
# the previous example in one command. It comes with GNU
# coreutils and BusyBox, but it is not part of POSIX and
# is not installed on macOS by default.

# Shuffle lines from standard input
echo "Shuffled:"
printf '%s\n' Alice Bob Carol Dave Eve | shuf

# -n limits the output, picking items without repeats
echo "Two winners:"
printf '%s\n' Alice Bob Carol Dave Eve | shuf -n 2

# -e shuffles its arguments instead of input lines
echo "Random color: $(shuf -n 1 -e red green blue)"

# -i shuffles a range of numbers. Leaving the second
# `$( )` unquoted joins its lines with spaces.
echo "1 to 100: $(shuf -i 1-100 -n 1)"
echo "1 to 10 in random order:" $(shuf -i 1-10)

# In a portable script, check for shuf and fall back to
# the awk version when it is missing
if command -v shuf >/dev/null 2>&1; then
    echo "Using shuf:"
    printf '%s\n' one two three | shuf
else
    echo "Using awk:"
    printf '%s\n' one two three |
        awk 'BEGIN { srand() } { print rand() "\t" $0 }' |
        sort -n |
        cut -f2-
fi
