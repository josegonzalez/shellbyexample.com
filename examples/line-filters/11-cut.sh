#!/bin/sh
# When you only need some fields from each line, `cut` is
# quicker to write than a `while read` loop. `-d` sets the
# delimiter and `-f` picks the fields to keep.

cat >/tmp/staff.txt <<'EOF'
alice:30:engineer:NYC
bob:25:designer:LA
carol:35:manager:Chicago
EOF

# One field
echo "=== Names (-f1) ==="
cut -d: -f1 /tmp/staff.txt

# Several fields, separated by commas. The output keeps
# the original delimiter.
echo "=== Name and job (-f1,3) ==="
cut -d: -f1,3 /tmp/staff.txt

# A range of fields
echo "=== Age to city (-f2-4) ==="
cut -d: -f2-4 /tmp/staff.txt

# The same result as `-f1,3` with a `while read` loop from
# splitting-fields. The loop is longer, but it can also
# reorder or reformat the fields, which `cut` can't.
echo "=== Same fields with read ==="
while IFS=: read -r name age job city; do
    printf '%s:%s\n' "$name" "$job"
done </tmp/staff.txt

rm /tmp/staff.txt
