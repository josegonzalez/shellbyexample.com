#!/bin/sh
# Backslash escape sequences in the format string stand
# for characters that are hard to type. `printf`
# interprets them the same way in every shell, which is
# not true of `echo`.
#
# - `\n` is a newline
# - `\t` is a tab
# - `\\` is a literal backslash
# - `\NNN` is the character with octal value NNN

printf 'Line one\nLine two\n'
printf 'Name\tSize\n'
printf 'notes\t512\n'
printf 'Windows path: C:\\Users\n'

# Octal escapes produce any byte. 101 in octal is 65,
# the ASCII code for `A`.
printf 'Octal 101: \101\n'

# Escapes are only interpreted in the format string, not
# in arguments passed to `%s`. The `%b` example later
# shows how to change that.
printf '%s\n' 'Tab:\tnot expanded'

# Many shells, including bash, also accept `\xHH` for a
# hex value, but POSIX doesn't require it. Use octal when
# your script needs to be portable.
