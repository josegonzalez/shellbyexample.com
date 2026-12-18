#!/bin/sh
# You can skip lines inside a loop with `if` and
# `continue`, but when the rule is "lines that match a
# pattern", `grep` is shorter and much faster. Put it in
# front of the loop so the loop only sees the lines it
# cares about.

cat >/tmp/fruit.txt <<'EOF'
apple 10 red
banana 20 yellow
Cherry 15 RED
date 25 brown
EOF

# Keep lines that contain "red"
echo "=== grep: matching lines ==="
grep "red" /tmp/fruit.txt | while read -r fruit count color; do
    printf '  %s (%s)\n' "$fruit" "$count"
done

# `-i` ignores case, so "RED" matches as well
echo "=== grep -i: ignore case ==="
grep -i "red" /tmp/fruit.txt | while read -r fruit count color; do
    printf '  %s (%s)\n' "$fruit" "$count"
done

# `-v` inverts the match and keeps lines that don't match
echo "=== grep -v: everything else ==="
grep -iv "red" /tmp/fruit.txt | while read -r fruit count color; do
    printf '  %s is %s\n' "$fruit" "$color"
done

rm /tmp/fruit.txt
