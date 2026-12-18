#!/bin/sh
# Why learn parameter expansion when commands like
# `basename`, `sed` and `cut` can already change text?
# Each of those is a separate program. Calling one from
# command substitution starts a new process, hands it the
# string and reads the result back.
#
# Parameter expansion happens inside the shell itself.
# There is no extra process, so it is much faster in a
# loop, and the `#` and `%` forms used below are POSIX,
# so they work in any shell.

file="report.txt"

# Both lines strip the `.txt` extension. The first runs
# an external program, the second does not.
echo "With basename:  $(basename "$file" .txt)"
echo "With expansion: ${file%.txt}"

# The difference adds up when you process many strings.
# This loop renames every file in a list without starting
# a single extra process.
for name in notes.txt todo.txt ideas.txt; do
    echo "Rename $name -> ${name%.txt}.md"
done
