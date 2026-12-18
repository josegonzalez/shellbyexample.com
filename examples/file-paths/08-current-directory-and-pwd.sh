#!/bin/sh
# The shell tracks the current working directory in
# the `$PWD` variable. The `pwd` command prints the
# same value. Both are useful for building absolute
# paths from relative ones.

echo "PWD variable: $PWD"
echo "pwd command:  $(pwd)"

# $PWD is a regular variable — it's faster to use
# than the pwd command because no subshell is needed.
echo ""
echo "Script running in: $PWD"
