#!/bin/sh
# Data often arrives as one string with a separator, like
# a comma-separated list or a colon-separated `PATH`. To
# work with the parts, you split the string.
#
# The shell splits unquoted expansions on the characters
# in `IFS`. Setting `IFS` to `,` and passing the string to
# `set --` turns each part into a positional parameter:
# `$1`, `$2` and so on, with the count in `$#`.

csv="apple,banana,cherry"
echo "Splitting: $csv"

# `set -f` turns off glob expansion, so a part like `*`
# is not replaced with file names
set -f
old_ifs="$IFS"
IFS=','
set -- $csv
IFS="$old_ifs"
set +f

echo "  Parts: $#"
echo "  First: $1"
echo "  Last:  $3"

# Be careful: `set --` replaces the script's own
# arguments. Save them first if you still need them.
for fruit in "$@"; do
    echo "  Fruit: $fruit"
done
