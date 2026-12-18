#!/bin/sh
# `xargs` reads items from standard input and runs a
# command with them as arguments. It connects commands
# that print lists, like `find`, to commands that take
# arguments, like `wc`.
#
# By default `xargs` passes as many items as it can to a
# single command. With `-I {}`, it runs the command once
# per line instead, replacing `{}` with that line.

# All items go to one command
printf 'apple\nbanana\ncherry\n' | xargs echo "Fruits:"

# One command per line
printf 'apple\nbanana\ncherry\n' | xargs -I {} echo "Processing {}"

# Count the lines in every file that find prints
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
printf 'a\nb\n' >"$dir/one.txt"
printf 'a\nb\nc\n' >"$dir/two.txt"
cd "$dir" || exit 1
find . -name '*.txt' | sort | xargs wc -l
