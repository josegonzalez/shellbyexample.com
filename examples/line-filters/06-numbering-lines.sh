#!/bin/sh
# Line numbers help you point at a problem: "error on line
# 3" is easier to find than "error somewhere in the file".
# A filter can number lines with a counter and `printf`.

cat >/tmp/app.log <<'EOF'
starting server
ERROR missing config
listening on port 8080
ERROR connection refused
EOF

# `%3d` pads the number to 3 characters so the text lines
# up, as covered in printf.
echo "=== Number every line ==="
n=1
while IFS= read -r line; do
    printf '%3d: %s\n' "$n" "$line"
    n=$((n + 1))
done </tmp/app.log

# When you only want the numbers of matching lines,
# `grep -n` does both jobs at once.
echo "=== Number only the errors (grep -n) ==="
grep -n "ERROR" /tmp/app.log

rm /tmp/app.log
