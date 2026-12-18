#!/bin/bash
# Joining is the reverse of splitting: you turn a list of
# values into one string with a separator, for example
# to write a CSV line.
#
# When an array is expanded as `"${array[*]}"` inside
# quotes, Bash joins the elements with the first
# character of `IFS`. Changing `IFS` inside a function
# with `local` keeps the change from leaking into the
# rest of the script. Note: arrays are a Bash feature.

join_by() {
    local IFS="$1"
    shift
    echo "$*"
}

fruits=("apple" "banana" "cherry")

# The default IFS starts with a space
echo "Default:   ${fruits[*]}"

echo "Comma:     $(join_by , "${fruits[@]}")"
echo "Pipe:      $(join_by '|' "${fruits[@]}")"

# Only the first character of IFS is used, so a
# multi-character separator like ", " gives just ","
echo "Two chars: $(join_by ', ' "${fruits[@]}")"
