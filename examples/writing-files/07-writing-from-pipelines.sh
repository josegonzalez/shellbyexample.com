#!/bin/sh
# Pipeline output can be redirected to a file with `>`
# just like any other command. This is how you save
# the result of a chain of filters.

# Filter and save — remove comment lines from a config
cat >/tmp/sample.conf <<'EOF'
# Database settings
host=localhost
port=5432
# Timeouts
timeout=30
EOF

grep -v '^#' /tmp/sample.conf >/tmp/clean.conf
echo "=== Filtered config ==="
cat /tmp/clean.conf

# Sort and deduplicate
cat <<'EOF' | sort -u >/tmp/unique.txt
banana
apple
banana
cherry
apple
EOF
echo ""
echo "=== Sorted unique ==="
cat /tmp/unique.txt

# Transform data with awk and save the result
cat <<'EOF' | awk '{print $1, $2 * 1.1}' >/tmp/adjusted.txt
alice 100
bob 200
carol 150
EOF
echo ""
echo "=== Adjusted values ==="
cat /tmp/adjusted.txt
