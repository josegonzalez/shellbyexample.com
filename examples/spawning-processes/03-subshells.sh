#!/bin/sh
# Wrapping commands in parentheses `( )` runs them in a
# subshell: a child copy of the current shell. The
# subshell starts with the parent's variables and working
# directory, but any changes it makes stay inside it.
#
# This is handy when a few commands need a different
# directory or different variables without affecting the
# rest of the script.

cd / || exit 1
name="parent"

(
    cd /tmp || exit 1
    # shellcheck disable=SC2030
    name="subshell"
    echo "Inside subshell: dir=$(pwd) name=$name"
)

# shellcheck disable=SC2031
echo "After subshell:  dir=$(pwd) name=$name"
