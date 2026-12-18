#!/bin/sh
# Bitwise operators work on the individual bits of a
# number: `&` (and), `|` (or), `^` (xor), `~` (not),
# `<<` (shift left) and `>>` (shift right).
#
# You'll meet them when one number stores several
# on/off flags. Unix file permissions are the best-known
# example: read is 4, write is 2 and execute is 1, and
# a permission digit is those values added together.

read_bit=4
write_bit=2
exec_bit=1

# `|` turns flags on. 4 | 2 is 6, which is "rw-".
perms=$((read_bit | write_bit))
echo "Read + write: $perms"

# `&` checks whether a flag is on. The result is non-zero
# when the bit is set.
echo "Has read:    $((perms & read_bit))"
echo "Has execute: $((perms & exec_bit))"

# `^` toggles a flag, and `& ~` turns one off.
echo "Toggle execute: $((perms ^ exec_bit))"
echo "Remove write:   $((perms & ~write_bit))"

# Shifting left by one doubles a number and shifting
# right by one halves it.
echo "5 << 1 = $((5 << 1))"
echo "5 << 3 = $((5 << 3))"
echo "40 >> 2 = $((40 >> 2))"
