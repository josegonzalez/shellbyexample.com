#!/bin/sh
# A `while read` loop wrapped in a function becomes a
# filter you can reuse. A function reads the stdin and
# writes the stdout of wherever it is called, so it fits
# into a pipeline just like `grep` or `sort`.

# Remove blank lines and `#` comments
strip_comments() {
    while IFS= read -r line; do
        case "$line" in
        '' | '#'*) continue ;;
        esac
        printf '%s\n' "$line"
    done
}

# Turn "key=value" lines into "key: value"
format_pairs() {
    while IFS='=' read -r key value; do
        printf '%-6s %s\n' "$key:" "$value"
    done
}

cat >/tmp/app.conf <<'EOF'
# Application settings
port=8080

name=demo
# debug=true
host=localhost
EOF

# Use one filter on its own
echo "=== strip_comments ==="
strip_comments </tmp/app.conf

# Chain both functions with a standard filter in between
echo "=== strip_comments | sort | format_pairs ==="
strip_comments </tmp/app.conf | sort | format_pairs

rm /tmp/app.conf
