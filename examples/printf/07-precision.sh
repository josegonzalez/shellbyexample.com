#!/bin/sh
# Precision is written as a `.` followed by a number, as
# in `%.2f` from the floating point example. What it
# means depends on the specifier.
#
# For `%f`, precision is the number of decimal places.
pi="3.14159265"
printf 'Default:    %f\n' "$pi"
printf '2 places:   %.2f\n' "$pi"
printf '4 places:   %.4f\n' "$pi"

# Width and precision can be combined. `%8.2f` means "two
# decimal places, at least 8 characters wide", which keeps
# the decimal points of a column aligned.
printf 'Amount: %8.2f\n' 5
printf 'Amount: %8.2f\n' 1234.5
printf 'Amount: %8.2f\n' 99.999

# For `%s`, precision is the maximum number of characters
# to print. Longer strings are cut off, which is useful
# for keeping long names from breaking a layout.
title="A very long document title that goes on"
printf 'Short: %.10s\n' "$title"

# Combining both gives a field that is always exactly
# 10 characters wide, whatever the input length.
printf '[%-10.10s]\n' "$title"
printf '[%-10.10s]\n' "Short"
