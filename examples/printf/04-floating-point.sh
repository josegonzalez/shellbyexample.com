#!/bin/sh
# Shell arithmetic only works with whole numbers, so
# `$((7 / 2))` is 3. `printf` can still display decimal
# numbers, which is handy when a value comes from a file,
# a command, or a user.
#
# `%f` prints a floating point number. By default it
# shows six digits after the decimal point.

price="19.5"
printf 'Default: %f\n' "$price"

# Add a precision with `.N` to control the number of
# decimal places. The value is rounded, not cut off.
printf 'Price:   $%.2f\n' "$price"
printf 'Rounded: %.1f\n' 2.46
printf 'Whole:   %.0f\n' 2.6

# A common trick is to do integer math in cents and let
# `printf` add the decimal point at the end.
total_cents=$((1999 * 3))
printf 'Total:   $%d.%02d\n' $((total_cents / 100)) $((total_cents % 100))

# `%e` prints the number in scientific notation, which is
# useful for very large or very small values.
printf 'Large: %e\n' 6020000
printf 'Small: %.2e\n' 0.000123
