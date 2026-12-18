#!/bin/sh
# Some commands only read their input from a file, such as
# a program that takes a config file path. Others need to
# read the same data more than once. A here-document (from
# the here-documents example) written into a temp file
# gives you that file without leaving anything behind.

tmpfile=$(mktemp)
trap 'rm -f "$tmpfile"' EXIT

cat >"$tmpfile" <<'EOF'
name=demo
port=8080
debug=false
EOF

echo "Config file: $tmpfile"

# Read it once to print each setting...
while IFS='=' read -r key value; do
    echo "  $key -> $value"
done <"$tmpfile"

# ...and again to count them
echo "Settings: $(wc -l <"$tmpfile")"
