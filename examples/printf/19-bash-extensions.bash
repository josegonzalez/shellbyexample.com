#!/bin/bash
# Bash's built-in `printf` adds a few specifiers that are
# not in POSIX. They are worth knowing when you write
# Bash scripts.
#
# `%q` prints a value quoted so the shell can read it back
# safely. This is useful when you need to show or log a
# command that someone could copy and run.
file="my report (final).txt"
printf 'Quoted: %q\n' "$file"
printf 'Command: rm %q\n' "$file"

# `%(FORMAT)T` formats a date and time without running the
# external `date` command. The argument is a Unix
# timestamp, or -1 for the current time. The FORMAT uses
# the same codes as `date`.
printf 'Epoch:  %(%Y-%m-%d %H:%M:%S)T\n' 0
printf 'Today:  %(%Y-%m-%d)T\n' -1

# A `*` in place of a width or precision reads it from
# the next argument, so the width can be a variable.
width=12
printf '[%*s]\n' "$width" "right"
printf '[%-*s]\n' "$width" "left"
