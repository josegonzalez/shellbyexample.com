#!/bin/bash
# The if-statements category used `=~` to check whether a
# string matches a regular expression. The match can do
# more than answer yes or no: Bash saves the matched text
# in the `BASH_REMATCH` array.
#
# `${BASH_REMATCH[0]}` holds the whole match, and each
# group in `( )` is saved at the next index. This lets
# you pull several parts out of a string in one step.
# Note: `=~` and `BASH_REMATCH` are Bash features.

version="app-v1.12.3"
echo "Version string: $version"

# Storing the regex in a variable avoids quoting problems
pattern='v([0-9]+)\.([0-9]+)\.([0-9]+)'

if [[ "$version" =~ $pattern ]]; then
    echo "  Whole match: ${BASH_REMATCH[0]}"
    echo "  Major:       ${BASH_REMATCH[1]}"
    echo "  Minor:       ${BASH_REMATCH[2]}"
    echo "  Patch:       ${BASH_REMATCH[3]}"
fi

# When the match fails, the test is false and you can
# handle the bad input
bad="app-latest"
if [[ ! "$bad" =~ $pattern ]]; then
    echo "No version found in '$bad'"
fi
