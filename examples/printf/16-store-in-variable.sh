#!/bin/sh
# `printf` writes to standard output, but often you want
# the formatted text in a variable instead, for example
# to build a filename or reuse a value later. Command
# substitution captures the output.

id=7
filename=$(printf 'backup-%03d.tar' "$id")
echo "Filename: $filename"

# Command substitution removes trailing newlines, so a
# `\n` at the end of the format makes no difference here.
with_newline=$(printf 'Total: %d\n' 42)
echo "Captured: [$with_newline]"

# Formatting a value once and reusing it keeps output
# consistent.
price=$(printf '%.2f' 3.5)
echo "Unit price: \$$price"
echo "Sale price: \$$price (no change)"
