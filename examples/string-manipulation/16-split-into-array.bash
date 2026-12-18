#!/bin/bash
# In Bash, the cleaner way to split a string is to read
# it into an array. `read -ra name` reads one line and
# splits it on `IFS` into the array `name`. Putting
# `IFS=,` in front of `read` changes it for that one
# command only, so you don't need to save and restore it.
#
# The `<<<` here-string from the here-documents category
# feeds the string to `read`. Unlike `set --`, this
# leaves the script's arguments alone. Note: arrays and
# here-strings are Bash features.

csv="apple,banana,cherry"
echo "Splitting: $csv"

IFS=',' read -ra fruits <<<"$csv"

echo "  Parts: ${#fruits[@]}"
for fruit in "${fruits[@]}"; do
    echo "  Fruit: $fruit"
done

# A practical case: list each directory in a
# colon-separated search path
search_path="/usr/local/bin:/usr/bin:/bin"
IFS=':' read -ra dirs <<<"$search_path"
echo "Search path has ${#dirs[@]} directories:"
for dir in "${dirs[@]}"; do
    echo "  $dir"
done
