#!/bin/sh
# A `0` before the width pads numbers with zeros instead
# of spaces. Zero padding is useful anywhere a number has
# to have a fixed number of digits.

printf 'Padded: %05d\n' 42
printf 'Padded: %08.2f\n' 3.14159

# Filenames sort correctly when their numbers are padded.
# Without padding, `img-10.jpg` sorts before `img-2.jpg`.
for i in 1 2 10; do
    printf 'img-%03d.jpg\n' "$i"
done

# Times and dates use two-digit fields.
hours=9
minutes=5
seconds=30
printf 'Time: %02d:%02d:%02d\n' "$hours" "$minutes" "$seconds"

# A `+` flag always shows the sign, which makes changes
# easier to read at a glance.
printf 'Change: %+d\n' 15
printf 'Change: %+d\n' -3
printf 'Change: %+.1f%%\n' 2.5
