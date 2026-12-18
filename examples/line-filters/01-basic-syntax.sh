#!/bin/sh
# A line filter is a program that reads text from standard
# input (stdin), changes it one line at a time, and writes
# the result to standard output (stdout). `grep`, `sort`
# and `tr` are all line filters.
#
# In the shell, you write your own filter with a
# `while read` loop:
#
#     while IFS= read -r line; do
#         ... use "$line" ...
#     done
#
# As covered in reading-files, `IFS=` keeps leading and
# trailing whitespace and `-r` keeps backslashes, so each
# line arrives exactly as it was written. If the input may
# be missing its final newline, add `|| [ -n "$line" ]` to
# the loop condition, as shown in reading-files.

# Pipe some text into the loop. Each pass of the loop gets
# one line in `$line`, and whatever the loop prints becomes
# the filter's output.
printf 'apple\nbanana\ncherry\n' | while IFS= read -r line; do
    printf '> %s\n' "$line"
done

# The loop ends when `read` reaches the end of the input.
# Empty input means the body never runs.
printf '' | while IFS= read -r line; do
    printf 'never printed: %s\n' "$line"
done
echo "Done"
