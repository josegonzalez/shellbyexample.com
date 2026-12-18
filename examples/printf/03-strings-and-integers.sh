#!/bin/sh
# Each placeholder is called a conversion specifier. The
# letter after `%` tells `printf` how to treat the
# argument. You'll use these four most often:
#
# - `%s` prints a string
# - `%d` prints a whole number (decimal integer)
# - `%c` prints the first character of a string
# - `%%` prints a literal `%` and uses no argument

user="alice"
files=42

printf 'User:  %s\n' "$user"
printf 'Files: %d\n' "$files"
printf 'Initial: %c\n' "$user"
printf 'Disk usage: 85%%\n'

# `%d` checks that its argument really is a number. Plain
# integers work, and so do values with a leading sign.
printf 'Negative: %d\n' -7
printf 'Signed:   %d\n' +7

# If the argument is not a number, `printf` prints an
# error to stderr, uses 0 in its place, and returns a
# non-zero exit status. The exact message depends on the
# shell, so it is hidden here with `2>/dev/null`.
printf 'Count: %d\n' "twelve" 2>/dev/null
echo "Exit status: $?"
