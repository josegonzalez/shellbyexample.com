#!/bin/sh
# Paths with redundant `.` (current directory) and `..`
# (parent directory) components can be simplified. Using
# a subshell with `cd` and `pwd` normalizes the path
# without changing the script's working directory.

normalize_path() {
    (cd "$1" 2>/dev/null && pwd)
}

echo "=== Normalize paths ==="
echo "/tmp/.      -> $(normalize_path "/tmp/.")"
echo "/tmp/./     -> $(normalize_path "/tmp/./")"

# The subshell (...) ensures cd doesn't affect the
# script's own working directory.
echo ""
echo "Working dir before: $PWD"
result=$(normalize_path "/tmp/.")
echo "Normalized /tmp/.: $result"
echo "Working dir after:  $PWD"
