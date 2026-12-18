#!/bin/sh
# Transforming each line is the most common job for a
# filter. Inside the loop, the parameter expansions from
# string-manipulation work on `$line` without starting any
# other program.

cat >/tmp/files.txt <<'EOF'
report.txt
notes.txt
todo.txt
EOF

# `${line%.txt}` removes the `.txt` suffix from each line
echo "=== Change the extension ==="
while IFS= read -r line; do
    printf '  %s.md\n' "${line%.txt}"
done </tmp/files.txt

# Some changes need an external command such as `tr`.
# Running it once per line works, but starts a new
# process for every line, which gets slow on large input.
echo "=== tr once per line (slow) ==="
while IFS= read -r line; do
    printf '  %s\n' "$line" | tr '[:lower:]' '[:upper:]'
done </tmp/files.txt

# `tr` is a filter itself, so it is faster to pipe the
# whole stream through it once.
echo "=== tr once for the whole stream (fast) ==="
tr '[:lower:]' '[:upper:]' </tmp/files.txt

rm /tmp/files.txt
