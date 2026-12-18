#!/bin/bash
# Bash keeps a stack of directories. `pushd` changes to
# a directory and pushes it onto the stack, and `popd`
# pops it off and returns to the one before. That's
# handy when visiting several directories in turn and
# then unwinding in order.
#
# Note: `pushd`, `popd`, and `dirs` are Bash features
# and are not available in POSIX sh.

mkdir -p /tmp/stack/first /tmp/stack/second

# `pushd` and `popd` print the stack after every change.
# Silence them and use `dirs -v` when you want to see
# it. Entry 0 is always the current directory.
pushd /tmp/stack/first >/dev/null || exit 1
pushd /tmp/stack/second >/dev/null || exit 1
echo "Now in: $PWD"
echo "Stack:"
dirs -v

popd >/dev/null || exit 1
echo "After popd: $PWD"

popd >/dev/null || exit 1
echo "After second popd: $PWD"
