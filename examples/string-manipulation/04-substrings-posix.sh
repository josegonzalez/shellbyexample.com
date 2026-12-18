#!/bin/sh
# POSIX sh has no `${var:offset:length}`, so portable
# scripts use an external command to take substrings.
#
# `cut -c` selects characters by position. Unlike Bash
# substrings, its positions start at 1, and a range like
# `1-4` includes both ends.

date="2026-12-17"
echo "Date: $date"
echo "Year with cut:  $(echo "$date" | cut -c1-4)"
echo "Month with cut: $(echo "$date" | cut -c6-7)"

# `expr STRING : REGEX` matches a regular expression
# against the start of the string. The part inside
# `\( \)` is what it prints. Each `.` matches one
# character, so `\(....\)` captures the first four.
echo "Year with expr: $(expr "$date" : '\(....\)')"

# `cut` is easier to read for fixed positions. `expr` is
# handy when the part you want is described by a pattern
# rather than a position, such as "everything before the
# @" in an email address, whose length changes.
email="jdoe@example.com"
echo "User with expr: $(expr "$email" : '\([^@]*\)')"
