#!/bin/sh
# When there are more arguments than placeholders,
# `printf` doesn't drop the extras. It starts the format
# string over again and keeps going until every argument
# has been used.
#
# This makes `printf` a loop without a loop. One call can
# print a whole list.

printf 'Item: %s\n' "apple" "banana" "cherry"

# With two placeholders, arguments are used in pairs.
printf '%-8s %d\n' "alice" 30 "bob" 25 "carol" 41

# This works well with `"$@"`, which expands to all of a
# script's arguments. Here `set --` fills `$@` for the
# demo.
set -- "first.txt" "second.txt" "third.txt"
printf 'Processing %s\n' "$@"

# If the arguments run out partway through a pass, the
# missing ones count as empty strings.
# shellcheck disable=SC2183
printf '%s=%s\n' "a" "1" "b"

# With no arguments at all, the format is still printed
# once, with each placeholder left empty.
# shellcheck disable=SC2183
printf '[%s]\n'
