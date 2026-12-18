#!/bin/sh
# Input from users and files often has stray spaces at
# the start or end. Trimming them before you compare or
# store the value avoids surprising mismatches.
#
# The simplest way is `sed`, removing whitespace at the
# start (`^`) and at the end (`$`) of the line.

padded="   hello world   "
echo "Padded:         '$padded'"

trimmed=$(echo "$padded" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
echo "With sed:       '$trimmed'"

# You can also trim with the `#` and `%` operators from
# earlier, without running `sed`. It takes two steps per
# side.
#
# `[![:space:]]` matches one character that is not
# whitespace. So `${padded%%[![:space:]]*}` removes
# everything from the first real character onward,
# leaving only the leading spaces.
leading="${padded%%[![:space:]]*}"

# Now remove exactly those leading spaces from the front
result="${padded#"$leading"}"

# Do the same for the end: find the trailing spaces,
# then remove them
trailing="${result##*[![:space:]]}"
result="${result%"$trailing"}"

echo "With expansion: '$result'"
