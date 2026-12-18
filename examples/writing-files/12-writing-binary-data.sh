#!/bin/sh
# `printf` can write raw bytes using hex escape
# sequences. This is useful when you need to create
# files with specific byte values — for example,
# binary headers or test fixtures.

# Write ASCII bytes as hex
printf '\x48\x65\x6c\x6c\x6f' >/tmp/binary.txt
echo "=== Hex bytes (spells 'Hello') ==="
cat /tmp/binary.txt
echo ""

# Write a null byte and verify with xxd or od
printf '\x00\x01\x02\x03' >/tmp/raw.bin
echo ""
echo "=== Raw bytes (od output) ==="
od -A x -t x1z /tmp/raw.bin
