#!/bin/sh
# Many filters reshape data: they pull fields out of each
# line and write them back in a different order or format.
# Give `read` more than one variable and it splits the
# line into fields for you.
#
# By default fields are separated by whitespace. Setting
# `IFS` on the `read` command changes the separator for
# that one command, as covered in reading-files.

# Split on whitespace and reorder the columns
echo "=== Reorder columns ==="
printf 'apple 10 red\nbanana 20 yellow\n' | while read -r fruit count color; do
    printf '  %s %s: %s\n' "$color" "$fruit" "$count"
done

# Split on commas and write the fields back out with a
# different separator, turning CSV into colon-separated
# data.
echo "=== Change the delimiter ==="
printf 'alice,30,engineer\nbob,25,designer\n' | while IFS=, read -r name age job; do
    printf '  %s:%s:%s\n' "$name" "$age" "$job"
done

# The last variable gets the rest of the line, including
# any extra separators. Here `message` holds every word
# after the log level.
echo "=== Rest of the line ==="
printf 'ERROR disk is full\nINFO backup finished\n' | while read -r level message; do
    printf '  level=%s message=%s\n' "$level" "$message"
done
