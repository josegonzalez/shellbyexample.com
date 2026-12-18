#!/bin/sh
# A glob like `dir/*` expands to every name in the
# directory, so a `for` loop can visit each one. Hidden
# names (starting with `.`) are not matched by `*`.

mkdir -p /tmp/photos/2024
touch /tmp/photos/beach.jpg /tmp/photos/city.jpg

echo "Everything in /tmp/photos:"
for entry in /tmp/photos/*; do
    echo "  $(basename "$entry")"
done

# Combine the loop with `-d` to visit only
# subdirectories
echo "Only directories:"
for entry in /tmp/photos/*; do
    [ -d "$entry" ] || continue
    echo "  $(basename "$entry")"
done

# When nothing matches, the shell leaves the pattern
# as it is, so the loop runs once with the literal text
mkdir -p /tmp/empty
echo "Empty directory, no guard:"
for entry in /tmp/empty/*; do
    echo "  $entry"
done

# Guard with `-e` to skip that case
echo "Empty directory, with guard:"
for entry in /tmp/empty/*; do
    [ -e "$entry" ] || continue
    echo "  $entry"
done
echo "  (nothing printed)"

# A name with a space comes through the glob intact,
# but it must stay quoted. Unquoted, the shell splits it
# into two words, and `ls` looks for two files that
# don't exist.
touch "/tmp/photos/summer trip.jpg"
entry="/tmp/photos/summer trip.jpg"

echo "Unquoted:"
ls $entry 2>/dev/null || echo "  ls failed: the name was split in two"

echo "Quoted:"
ls "$entry"
