#!/bin/sh
# Random strings are useful for passwords, tokens and
# identifiers. These have to be unpredictable, so build
# them from `/dev/urandom`, never from `$RANDOM` or
# awk's `rand()`, which can be guessed from their seed.
#
# `tr -dc` deletes every character not in the given set,
# so feeding it random bytes leaves a stream of only the
# characters you allow. `head -c` stops after a number of
# characters. `LC_ALL=C` makes `tr` treat the input as
# plain bytes; without it, some systems (like macOS)
# complain about invalid characters.

password=$(LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 16)
echo "Password: $password"

# Change the set to change what the string contains
pin=$(LC_ALL=C tr -dc '0-9' </dev/urandom | head -c 6)
echo "PIN:      $pin"

# For a hex token, have `od` print bytes as hex (-tx1)
# and remove the spaces and newlines between them. Each
# byte becomes two hex characters.
token=$(od -An -N16 -tx1 /dev/urandom | tr -d ' \n')
echo "Token:    $token"
