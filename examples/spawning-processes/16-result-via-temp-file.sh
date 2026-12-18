#!/bin/sh
# A background job runs in its own process, so it can't
# set variables in the main script. The simplest way to
# get a result back is for the job to write it to a file,
# and for the script to read that file after `wait`.
#
# Temporary files from `mktemp`, covered in
# temporary-files, are a good fit for this.

tmpfile=$(mktemp)
trap 'rm -f "$tmpfile"' EXIT

(
    sleep 1
    echo "42 records" >"$tmpfile"
) &
pid=$!

echo "Doing other work while the job runs..."

wait "$pid"
echo "Job result: $(cat "$tmpfile")"
