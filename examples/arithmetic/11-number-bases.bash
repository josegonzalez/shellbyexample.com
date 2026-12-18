#!/bin/bash
# Numbers don't have to be written in decimal. Shell
# arithmetic follows C conventions: a `0x` prefix means
# hexadecimal and a leading `0` means octal. These work
# in POSIX sh as well as Bash.

echo "Hex 0xFF  = $((0xFF))"
echo "Octal 017 = $((017))"

# Bash adds a `base#number` form for any base from 2 to
# 64. This is Bash-specific.
echo "Binary 2#1010 = $((2#1010))"
echo "Base 36 36#z  = $((36#z))"

# The leading-zero rule is a common trap. Values like
# hours, months or zero-padded IDs often start with 0,
# and `08` or `09` aren't valid octal numbers, so the
# expression fails. A subshell keeps the error from
# stopping this script.
month="09"
if ! (echo "Next month: $((month + 1))") 2>/dev/null; then
    echo "Error: '$month' is treated as octal"
fi

# In Bash, a `10#` prefix forces base 10 and fixes it.
echo "Next month: $((10#$month + 1))"
