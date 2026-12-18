#!/bin/sh
# The `printf` command prints formatted text. It takes a
# format string, followed by the values to put into it:
#
#     printf FORMAT [ARGUMENTS...]
#
# The format string is printed as-is, except for two
# kinds of special sequences. A `%` starts a placeholder
# that is replaced by the next argument, and a `\` starts
# an escape sequence such as `\n` for a newline.

# `%s` is the simplest placeholder. It is replaced by the
# next argument as a string.
printf 'Hello, %s!\n' "World"

# Unlike `echo`, `printf` never adds a newline on its own.
# Without `\n`, the next output continues on the same line.
printf 'No newline here. '
printf 'This continues the same line.\n'

# Format strings are usually written in single quotes so
# the shell leaves `\` and `$` alone and passes them to
# `printf` untouched. Values go in the arguments.
name="Alice"
printf 'Welcome back, %s.\n' "$name"
