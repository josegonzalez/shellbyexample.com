#!/bin/sh
# Saving the current directory and changing back works,
# but it's easy to forget the way back, especially when
# something fails halfway. A subshell is simpler:
# commands inside `( )` run in a copy of the shell, so a
# `cd` inside it is undone when the subshell ends.

mkdir -p /tmp/project/build
touch /tmp/project/build/app.o

echo "Before: $PWD"

# `exit` inside a subshell only leaves the subshell
(
    cd /tmp/project/build || exit 1
    echo "Inside subshell: $PWD"
    ls
)

echo "After: $PWD"

# Variables set inside the subshell disappear too
(
    status="built"
    echo "Inside subshell, status=$status"
)
echo "Outside, status=${status:-unset}"

# A common one-liner: run a single command from another
# directory without moving the rest of the script
echo "Listing /tmp/project from a subshell:"
(cd /tmp/project && ls)
