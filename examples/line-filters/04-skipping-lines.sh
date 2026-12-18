#!/bin/sh
# Real input is messy. Config files have blank lines and
# comments, and CSV files start with a header row. A
# filter often needs to skip lines like these before it
# does its real work.

cat >/tmp/servers.conf <<'EOF'
# Production servers
web1

web2
# db1 is retired
db2
EOF

# `continue` jumps to the next line. A `case` statement
# matches both empty lines and lines starting with `#`.
echo "=== Skip blanks and comments ==="
while IFS= read -r line; do
    case "$line" in
    '' | '#'*) continue ;;
    esac
    printf '  server: %s\n' "$line"
done </tmp/servers.conf

cat >/tmp/people.csv <<'EOF'
name,age,city
Alice,30,NYC
Bob,25,LA
EOF

# To skip a header, call `read` once before the loop. The
# braces group both commands so they share the same input:
# the first `read` takes the header, and the loop gets
# everything after it.
echo "=== Skip the header ==="
{
    IFS= read -r header
    printf '  columns: %s\n' "$header"
    while IFS=, read -r name age city; do
        printf '  %s (age %s) from %s\n' "$name" "$age" "$city"
    done
} </tmp/people.csv

rm /tmp/servers.conf /tmp/people.csv
