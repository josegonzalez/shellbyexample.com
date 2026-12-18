#!/bin/bash
# `declare -i` marks a variable as an integer. From then
# on, every value assigned to it is evaluated as
# arithmetic, without needing `$(( ))`. This is
# Bash-specific.

declare -i total
total="5 + 3"
echo "total=\"5 + 3\" gives: $total"

total="total * 2"
echo "total=\"total * 2\" gives: $total"

# This changes what `+=` means. On a normal variable it
# appends text, but on an integer variable it adds.
plain=10
# shellcheck disable=SC2324
plain+=5
echo "Plain variable 10 += 5:   $plain"

declare -i counter=10
counter+=5
echo "Integer variable 10 += 5: $counter"

# Be careful with values that aren't numbers. Text is
# treated as the name of a variable, and an unset name
# counts as 0, so mistakes don't produce an error.
declare -i port
port="eighty"
echo "port=\"eighty\" gives: $port"
