#!/bin/sh
# The real power of filters shows up when you chain them.
# Each stage does one small job and passes its output to
# the next. Here a few filters answer the question "which
# pages are failing most often?" from a web server log.

cat >/tmp/access.log <<'EOF'
200 GET /home
404 GET /missing
500 GET /api/orders
200 GET /about
404 GET /missing
500 GET /api/orders
404 GET /old-page
500 GET /api/orders
EOF

# Stage by stage:
#
# - `grep -v '^200'` drops the successful requests
# - `cut -d' ' -f3` keeps only the page path
# - `sort` groups identical paths together
# - `uniq -c` counts each path
# - `sort -rn` puts the biggest count first
# - `head -n 2` keeps the top two
echo "=== Top failing pages ==="
grep -v '^200' /tmp/access.log |
    cut -d' ' -f3 |
    sort |
    uniq -c |
    sort -rn |
    head -n 2

# Filters can be mixed with your own loops. This version
# ends with a `while read` loop that formats the counts.
echo "=== Formatted report ==="
grep -v '^200' /tmp/access.log |
    cut -d' ' -f3 |
    sort |
    uniq -c |
    sort -rn |
    while read -r count path; do
        printf '  %-12s failures: %s\n' "$path" "$count"
    done

rm /tmp/access.log
