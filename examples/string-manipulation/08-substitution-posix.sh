#!/bin/sh
# In POSIX sh, replacing text means using `sed`, the
# stream editor. Its `s/old/new/` command replaces the
# first match on each line, and adding `g` replaces
# every match.
#
# `sed` is also the right tool when the pattern needs a
# full regular expression, or when you are editing many
# lines at once rather than one variable.

msg="hello world world"
echo "Original:      $msg"
echo "Replace first: $(echo "$msg" | sed 's/world/universe/')"
echo "Replace all:   $(echo "$msg" | sed 's/world/universe/g')"

# `^` anchors to the start and `$` to the end, like the
# `#` and `%` anchors in Bash substitution
echo "At start:      $(echo "$msg" | sed 's/^hello/hi/')"
echo "At end:        $(echo "$msg" | sed 's/world$/planet/')"

# Regular expressions can match things globs can't, such
# as "one or more digits"
version="release-v12-final"
echo "Number only:   $(echo "$version" | sed 's/[^0-9]*\([0-9][0-9]*\).*/\1/')"
