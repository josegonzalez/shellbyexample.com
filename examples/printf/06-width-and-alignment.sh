#!/bin/sh
# Text in columns is easier to read when the columns line
# up. A number between `%` and the letter sets the
# minimum width of the field. `printf` pads shorter values
# with spaces until they fill that width.
#
# By default values are right-aligned. A `-` before the
# width left-aligns them instead. The `|` characters here
# only show where each field starts and ends.

printf '|%10s|\n' "right"
printf '|%-10s|\n' "left"
printf '|%10d|\n' 42
printf '|%-10d|\n' 42

# The width is a minimum, not a maximum. A longer value is
# printed in full and pushes the rest of the line over.
printf '|%5s|\n' "much longer than five"

# The usual convention is to left-align text and
# right-align numbers, so the digits line up.
printf '%-10s %6s\n' "Name" "Size"
printf '%-10s %6d\n' "notes.txt" 512
printf '%-10s %6d\n' "photo.jpg" 204800
printf '%-10s %6d\n' "a.out" 16
