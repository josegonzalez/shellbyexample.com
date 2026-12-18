#!/bin/sh
# A plain `mktemp` gives names like `/tmp/tmp.k3J9xQ2mPa`.
# If your script leaves files behind, nothing in that name
# says where they came from. Pass a template to choose
# the directory and prefix yourself.
#
# The trailing X's are replaced with random characters.
# GNU `mktemp` needs at least 3 of them, but use 6 or
# more so the name is hard to guess.

tmpfile=$(mktemp /tmp/myapp.XXXXXX)
echo "Prefix 'myapp': $tmpfile"
rm "$tmpfile"

# More X's means more randomness
tmpfile=$(mktemp /tmp/myapp.XXXXXXXXXX)
echo "Ten X's: $tmpfile"
rm "$tmpfile"

# Too few X's is an error
if ! mktemp /tmp/myapp.XX 2>/dev/null; then
    echo "Two X's: rejected"
fi
