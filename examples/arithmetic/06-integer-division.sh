#!/bin/sh
# Shell arithmetic only works with whole numbers. When
# you divide, the result is truncated: anything after
# the decimal point is thrown away, not rounded.

echo "7 / 2 = $((7 / 2))"
echo "9 / 10 = $((9 / 10))"

# The `%` (remainder) operator picks up what division
# leaves behind. Together they split a number into
# parts, like turning seconds into minutes and seconds.
elapsed=125
minutes=$((elapsed / 60))
seconds=$((elapsed % 60))
echo "$elapsed seconds is ${minutes}m ${seconds}s"

# A remainder of 0 means one number divides another
# evenly. Checking `% 2` is the usual even/odd test.
for n in 4 7; do
    if [ $((n % 2)) -eq 0 ]; then
        echo "$n is even"
    else
        echo "$n is odd"
    fi
done

# Because of truncation, multiply before you divide.
# Dividing first loses the fraction and gives 0.
done_tasks=3
all_tasks=8
# shellcheck disable=SC2017
echo "Divide first:   $((done_tasks / all_tasks * 100))%"
echo "Multiply first: $((done_tasks * 100 / all_tasks))%"

# To round to the nearest whole number instead of
# truncating, add half the divisor before dividing.
echo "Rounded: $(((done_tasks * 100 + all_tasks / 2) / all_tasks))%"

# Dividing by zero is an error that stops the script,
# so check the divisor first when it comes from input.
divisor=0
if [ "$divisor" -eq 0 ]; then
    echo "Cannot divide by zero"
else
    echo "Result: $((100 / divisor))"
fi
