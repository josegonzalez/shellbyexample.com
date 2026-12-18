#!/bin/bash
# Several patterns help you write files safely,
# avoiding accidental overwrites or partial writes.

# Conditional write — only create if file is absent
rm -f /tmp/nooverwrite.txt
echo "Original" >/tmp/nooverwrite.txt
if [ ! -f /tmp/nooverwrite.txt ]; then
    echo "Replaced" >/tmp/nooverwrite.txt
fi
echo "=== Conditional write ==="
cat /tmp/nooverwrite.txt

# Noclobber — the shell prevents > from overwriting
# an existing file. Use >| to override when needed.
echo "existing" >/tmp/noclobber.txt
set -o noclobber
echo "overwrite" >/tmp/noclobber.txt 2>/tmp/noclobber-err.txt || true
echo ""
echo "=== Noclobber blocked overwrite ==="
cat /tmp/noclobber.txt
echo "error: $(cat /tmp/noclobber-err.txt)"
echo ">| forces it:" "$(echo "forced" >|/tmp/noclobber.txt && cat /tmp/noclobber.txt)"
set +o noclobber

# Atomic write — write to a temp file first, then
# rename. This ensures readers never see a half-
# written file, because mv is atomic on the same
# filesystem.
atomic_write() {
    tmpfile=$(mktemp)
    cat >"$tmpfile"
    mv "$tmpfile" "$1"
}
echo ""
echo "=== Atomic write ==="
echo "Important data" | atomic_write /tmp/atomic.txt
cat /tmp/atomic.txt
