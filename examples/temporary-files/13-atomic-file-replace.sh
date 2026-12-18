#!/bin/sh
# Writing directly to a file that other programs read is
# risky. While you write, a reader can see a half-written
# file, and if your script dies midway the file stays
# broken.
#
# Instead, write the new content to a temp file and `mv`
# it over the target. Within one filesystem `mv` is a
# rename, which happens all at once: readers see either
# the old file or the new one, never a mix.
#
# Create the temp file in the same directory as the target,
# using `dirname` from the file-paths example. On a
# different filesystem, `mv` would have to copy the data,
# which is not atomic.

target=/tmp/settings.conf
echo "version=1" >"$target"
echo "Before: $(cat "$target")"

tmpfile=$(mktemp "$(dirname "$target")/settings.XXXXXX")
echo "version=2" >"$tmpfile"

# mktemp made the file private. Loosen it if other
# programs need to read the result.
chmod 644 "$tmpfile"
mv "$tmpfile" "$target"

echo "After:  $(cat "$target")"
rm "$target"
