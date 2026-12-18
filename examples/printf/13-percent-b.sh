#!/bin/sh
# `%s` prints its argument exactly as given, so a `\n`
# inside a value stays as the two characters `\` and `n`.
# Sometimes you want the opposite, for example when a
# message with escapes comes from a variable or a config
# file.
#
# `%b` is like `%s`, but it interprets backslash escapes
# in the argument, the same way they work in the format
# string.

message='Line one\nLine two\tTabbed'

echo "With %s:"
printf '%s\n' "$message"

echo "With %b:"
printf '%b\n' "$message"

# `%b` uses `\0NNN` for octal values in arguments, with a
# leading zero.
printf '%b\n' 'Octal: \0101'

# Choose based on whether the data should be trusted to
# contain formatting. Use `%s` for anything from users or
# files, and `%b` only when the escapes are intentional.
