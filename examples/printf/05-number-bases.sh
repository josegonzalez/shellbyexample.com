#!/bin/sh
# `printf` can show a whole number in other bases. This
# comes up when working with file permissions, colors,
# byte values, and other low-level data.
#
# - `%x` prints hexadecimal with lowercase letters
# - `%X` prints hexadecimal with uppercase letters
# - `%o` prints octal

printf 'Decimal 255 in hex:   %x\n' 255
printf 'Decimal 255 in HEX:   %X\n' 255
printf 'Decimal 493 in octal: %o\n' 493

# The `#` flag adds the usual prefix, `0x` for hex and
# `0` for octal, so readers can tell which base it is.
printf 'With prefix: %#x %#o\n' 255 493

# Going the other way, `printf` accepts numbers written
# with those prefixes and prints them in decimal.
printf 'Hex 0xff is %d\n' 0xff
printf 'Octal 0755 is %d\n' 0755

# File permissions are a practical example. `chmod 755`
# uses octal, where each digit is a group of read, write
# and execute bits.
perms=$((0755))
printf 'Permissions: %o (decimal %d)\n' "$perms" "$perms"

# Web colors are three hex bytes. Combine `%02x` (zero
# padding is covered later) to build one from numbers.
printf 'Orange: #%02x%02x%02x\n' 255 165 0
