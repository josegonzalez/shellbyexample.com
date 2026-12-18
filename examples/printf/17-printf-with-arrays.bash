#!/bin/bash
# Format reuse, covered earlier, pairs well with Bash
# arrays. `"${array[@]}"` expands to every element as a
# separate argument, so `printf` applies the format to
# each one in turn. Arrays are a Bash feature.

fruits=("apple" "banana" "cherry")

# One line per element, no loop needed.
printf -- '- %s\n' "${fruits[@]}"

# Wrap each element in quotes to see exactly what each
# value is, including spaces.
files=("notes.txt" "my report.pdf" "photo.jpg")
printf '"%s"\n' "${files[@]}"

# Leave off the `\n` to join elements on a single line.
# The trailing separator is printed too, so it's often
# trimmed or ignored.
printf '%s, ' "${fruits[@]}"
echo

# A loop is still useful when each line needs more than
# the element itself, such as a position number.
for i in "${!fruits[@]}"; do
    printf '%d. %s\n' $((i + 1)) "${fruits[i]}"
done
