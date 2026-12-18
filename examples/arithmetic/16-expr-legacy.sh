#!/bin/sh
# Before `$(( ))` existed, shells did math with the
# external `expr` command. You'll still find it in old
# scripts, so it is worth recognizing, but new scripts
# should use `$(( ))`.
#
# `expr` takes each number and operator as a separate
# argument, so the spaces are required, and it prints
# the result, so you need command substitution to
# capture it.

# shellcheck disable=SC2003
echo "5 + 3 = $(expr 5 + 3)"
# shellcheck disable=SC2003
echo "10 - 4 = $(expr 10 - 4)"
# shellcheck disable=SC2003
echo "20 / 4 = $(expr 20 / 4)"

# `*` has to be escaped or quoted, otherwise the shell
# expands it into a list of file names before `expr`
# ever sees it.
# shellcheck disable=SC2003
echo "6 * 7 = $(expr 6 \* 7)"

# Without spaces, `expr` sees one string argument and
# prints it back unchanged.
# shellcheck disable=SC2003,SC2307
echo "Without spaces: $(expr 5+3)"
