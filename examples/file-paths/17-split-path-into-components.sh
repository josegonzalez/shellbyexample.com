#!/bin/sh
# Splitting a path into its individual directory
# components can be done with `tr` to convert slashes
# to newlines, then reading each line. Empty components
# from leading slashes are filtered out.

path="/usr/local/bin/script"
echo "Path: $path"
echo "Components:"
echo "$path" | tr '/' '\n' | while read -r component; do
    [ -n "$component" ] && echo "  $component"
done
