#!/bin/sh
# It is tempting to pass a variable straight to `printf`
# as the format string. That works until the value
# contains a `%` or `\`, which `printf` then treats as
# formatting instead of text.
#
# The fix is to always keep data out of the format string.
# Put a fixed format first and pass the data as an
# argument.

tip="Use %s to print strings"

# Unsafe: the `%s` in the data is read as a placeholder,
# and with no arguments left it prints nothing.
# shellcheck disable=SC2059
printf "$tip\n"

# Safe: the data is an argument, so it is printed as-is.
printf '%s\n' "$tip"

# The same applies to backslashes.
file='report\new.txt'
# shellcheck disable=SC2059
printf "Unsafe: $file\n"
printf 'Safe:   %s\n' "$file"

# A format string that starts with `-` can be mistaken
# for an option. `--` marks the end of options, so
# everything after it is treated as the format.
printf -- '-- separator --\n'
