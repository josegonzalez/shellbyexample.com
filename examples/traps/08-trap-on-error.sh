#!/bin/sh
# EXIT traps run even when scripts exit with an error. This
# ensures cleanup happens regardless of how the script ends.
#
# The subshell below stands in for a whole script, so we can
# print its exit code after it ends.

(
    trap 'echo "Cleanup ran"' EXIT

    echo "About to exit with error..."
    exit 1
)
echo "Script exited with: $?"
