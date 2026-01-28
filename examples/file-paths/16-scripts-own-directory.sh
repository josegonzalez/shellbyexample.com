#!/bin/sh
# Determining the directory where the currently running
# script lives is essential for finding config files or
# resources relative to the script. The `$0` variable
# holds the script's path, but it may be relative or
# a symlink.

# This function resolves symlinks and returns the
# script's true directory.
script_dir() {
    if command -v readlink >/dev/null 2>&1; then
        dir=$(dirname "$(readlink -f "$0" 2>/dev/null || echo "$0")")
    else
        dir=$(dirname "$0")
    fi
    (cd "$dir" 2>/dev/null && pwd) || echo "$dir"
}

echo "Script path (\$0): $0"
echo "Script directory:  $(script_dir)"
