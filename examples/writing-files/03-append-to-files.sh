#!/bin/sh
# The `>>` operator appends to a file instead of
# overwriting it. This is essential for log files
# and any situation where you want to add to
# existing content.

# Start a fresh file with >, then append with >>
echo "Line 1" >/tmp/append.txt
echo "Line 2" >>/tmp/append.txt
echo "Line 3" >>/tmp/append.txt
echo "=== Appended lines ==="
cat /tmp/append.txt

# A common pattern is building a log across a loop
echo "" >/tmp/build.log
for step in "download" "compile" "install"; do
    echo "[$(date)] $step" >>/tmp/build.log
done
echo ""
echo "=== Build log ==="
cat /tmp/build.log

# >> also creates the file if it doesn't exist yet,
# so it's safe to use without checking first.
rm -f /tmp/fresh.txt
echo "First entry" >>/tmp/fresh.txt
echo ""
echo "=== Created via append ==="
cat /tmp/fresh.txt
