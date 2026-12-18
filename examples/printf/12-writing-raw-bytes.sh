#!/bin/sh
# Octal escapes from the previous example can produce
# any byte value, not just printable characters. That
# makes `printf` a simple way to write exact bytes to a
# file, for example a binary header or a test fixture.
#
# `echo` and here-documents can't do this reliably,
# because they work with text and add a newline.

# Each `\NNN` is one byte. These five spell "Hello".
printf '\110\145\154\154\157' >/tmp/hello.txt
echo "=== Octal bytes ==="
cat /tmp/hello.txt
echo ""

# Bytes that aren't printable, including the null byte
# `\000`, are written as-is. `od` shows each byte in hex
# so you can check exactly what was written.
printf '\000\001\002\003' >/tmp/raw.bin
echo ""
echo "=== Raw bytes (od output) ==="
od -A x -t x1z /tmp/raw.bin

rm -f /tmp/hello.txt /tmp/raw.bin
