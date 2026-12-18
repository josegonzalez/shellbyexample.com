#!/bin/sh
# Why use `printf` when `echo` already prints text?
# `echo` is simple, but its behavior is not the same in
# every shell. Some versions treat a first argument of
# `-n` or `-e` as an option, and some interpret
# backslashes like `\t` while others print them literally.
# POSIX leaves both cases undefined.
#
# `printf` behaves the same everywhere. When you print
# data you don't control, such as user input or file
# contents, `printf '%s\n'` prints it exactly.

# This value happens to look like an `echo` option.
value="-n"

# `echo` may treat it as the "no newline" flag and print
# nothing at all.
# shellcheck disable=SC2116
echo "echo:   [$(echo "$value")]"

# `printf` always prints it as data.
printf 'printf: [%s]\n' "$value"

# The same goes for backslashes. Depending on the shell,
# `echo` might turn `\t` into a tab. `printf '%s'` never
# does.
path='C:\temp\new'
printf 'Path: %s\n' "$path"

# `printf` can also lay out text, which `echo` can't do
# without counting spaces by hand. Here `%-8s` pads each
# name to 8 characters so the numbers line up.
printf '%-8s %3d\n' "apples" 5
printf '%-8s %3d\n' "kiwis" 12
printf '%-8s %3d\n' "bananas" 120
