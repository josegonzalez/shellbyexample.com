#!/bin/sh
# Combining a loop with `&` starts one background job per
# item. Functions can run in the background just like
# commands, which keeps each task's steps in one place.
#
# The jobs finish in whatever order they finish, so the
# output may not match the order they were started in.

process_file() {
    sleep 1
    echo "Processed $1"
}

for file in a.txt b.txt c.txt; do
    process_file "$file" &
done

wait
echo "All files processed"
