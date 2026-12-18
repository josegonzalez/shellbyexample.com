#!/bin/bash
# `$RANDOM` always returns 0 to 32767, but you usually
# want a smaller range, like 1 to 6 for a die. The
# remainder operator `%` from arithmetic does this:
# `RANDOM % N` is always between 0 and N-1.

echo "0 to 9:    $((RANDOM % 10))"
echo "0 to 99:   $((RANDOM % 100))"

# To start somewhere other than 0, add the minimum. The
# general formula for min to max (inclusive) is:
#
#   RANDOM % (max - min + 1) + min
min=1
max=6
echo "Die roll:  $((RANDOM % (max - min + 1) + min))"

min=50
max=100
echo "50 to 100: $((RANDOM % (max - min + 1) + min))"

# `$RANDOM` stops at 32767. For bigger ranges, combine
# two values: the first is shifted up past the second,
# giving 0 to 1073741823.
big=$((RANDOM * 32768 + RANDOM))
echo "0 to 999999: $((big % 1000000))"

# Note: `%` is slightly unfair when the range does not
# divide evenly into 32768. With `RANDOM % 10000`, the
# values 0-2767 can come up four ways and the rest only
# three. For dice and coin flips this does not matter,
# but it is one reason not to use `$RANDOM` for anything
# that has to be fair or secure.
