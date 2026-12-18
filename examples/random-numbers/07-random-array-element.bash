#!/bin/bash
# Picking a random item from a list is one of the most
# common uses of random numbers. With a Bash array, use
# `${#array[@]}` for the number of items, and `%` to
# turn `$RANDOM` into a valid index from 0 to count-1.

fruits=("apple" "banana" "cherry" "date" "elderberry")
count=${#fruits[@]}
index=$((RANDOM % count))
echo "Index $index of $count: ${fruits[$index]}"

# Array indexes are already arithmetic, so the math can
# go inside the brackets directly. Picking several times
# this way can repeat items.
for pick in 1 2 3; do
    echo "Pick $pick: ${fruits[RANDOM % count]}"
done

# To draw without repeats, remove each drawn item.
# `unset` leaves a gap in the indexes, so rebuild the
# array to close it before the next draw.
deck=("ace" "king" "queen" "jack" "ten")
for draw in 1 2 3; do
    index=$((RANDOM % ${#deck[@]}))
    echo "Draw $draw: ${deck[index]}"
    unset 'deck[index]'
    deck=("${deck[@]}")
done
echo "Left in deck: ${deck[*]}"

# The same works on a list of files from a glob
mkdir -p /tmp/random-demo
touch /tmp/random-demo/a.txt /tmp/random-demo/b.txt /tmp/random-demo/c.txt
files=(/tmp/random-demo/*.txt)
echo "Random file: ${files[RANDOM % ${#files[@]}]}"
rm -r /tmp/random-demo
