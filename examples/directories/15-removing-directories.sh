#!/bin/sh
# `rmdir` only removes empty directories. That's a
# safety feature: it can never delete files you didn't
# mean to.

mkdir -p /tmp/cache/a/b
touch /tmp/cache/data.bin

if ! rmdir /tmp/cache 2>/dev/null; then
    echo "rmdir refused: /tmp/cache is not empty"
fi

# `rmdir -p` removes a directory and then each parent
# named in the path, stopping with an error at the
# first one that isn't empty. Using a relative path from
# a subshell limits it to `a/b`.
(cd /tmp/cache && rmdir -p a/b)
echo "After rmdir -p, /tmp/cache holds: $(ls -A /tmp/cache)"

# `rm -r` removes a directory and everything in it.
# There is no undo and no trash can, and `-f` also
# silences errors and prompts, so double-check the path
# first.
rm -r /tmp/cache
[ -d /tmp/cache ] || echo "/tmp/cache removed"

# A classic mistake: if a variable is empty,
# `rm -rf "$dir/"` becomes `rm -rf "/"`.
# `${dir:?message}` stops with an error when the
# variable is empty or unset, so `rm` never runs. That
# error ends the shell, so it runs in a subshell here.
dir=""
(rm -rf "${dir:?is empty}/") 2>/dev/null || echo "Refused: dir is empty"

# For throwaway directories, `mktemp -d` with a cleanup
# `trap` is safer still. The temporary-files example
# covers it.
