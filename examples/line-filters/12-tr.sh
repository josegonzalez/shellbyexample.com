#!/bin/sh
# `tr` works on characters rather than lines. It reads
# stdin and replaces, deletes or squeezes characters,
# which makes it handy for cleaning up a stream before
# other filters see it.

# Map one set of characters to another. Here lowercase
# becomes uppercase.
echo "=== Change case ==="
printf 'hello\nworld\n' | tr '[:lower:]' '[:upper:]'

# Replace one character with another. Turning newlines
# into spaces joins every line into one.
echo "=== Join lines ==="
printf 'a\nb\nc\n' | tr '\n' ' '
echo

# `-d` deletes the listed characters
echo "=== Delete digits (-d) ==="
printf 'order 42 shipped\nbox 7 lost\n' | tr -d '[:digit:]'

# Deleting the digits left two spaces in a row. `-s`
# squeezes runs of the same character into one, which
# tidies uneven spacing like this.
echo "=== Squeeze spaces (-s) ==="
printf 'order 42 shipped\nbox 7 lost\n' | tr -d '[:digit:]' | tr -s ' '
