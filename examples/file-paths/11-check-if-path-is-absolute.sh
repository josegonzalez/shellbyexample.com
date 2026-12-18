#!/bin/sh
# You can check whether a path is absolute or relative
# by testing if it starts with `/`. A `case` statement
# is the most portable way to do this pattern match.

is_absolute() {
    case "$1" in
        /*) return 0 ;;
        *)  return 1 ;;
    esac
}

echo "=== Checking paths ==="
is_absolute "/home/user" && echo "/home/user is absolute"
is_absolute "relative/path" || echo "relative/path is relative"
is_absolute "./local" || echo "./local is relative"
is_absolute "/" && echo "/ is absolute"
