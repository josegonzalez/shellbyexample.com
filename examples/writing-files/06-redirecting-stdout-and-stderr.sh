#!/bin/sh
# Commands produce two output streams: stdout (file
# descriptor 1) for normal output, and stderr (file
# descriptor 2) for errors. You can redirect each
# stream independently.

# Redirect stdout only — stderr still prints to screen
echo "=== Stdout to file, stderr to screen ==="
ls /tmp /nonexistent >/tmp/out.txt 2>/dev/null
cat /tmp/out.txt | head -3

# Redirect stderr only — capture error messages
ls /nonexistent 2>/tmp/err.txt
echo ""
echo "=== Captured stderr ==="
cat /tmp/err.txt

# Redirect both to the same file with 2>&1
# The order matters: redirect stdout first, then
# point stderr at the same destination.
ls /tmp /nonexistent >/tmp/both.txt 2>&1
echo ""
echo "=== Both streams combined ==="
tail -1 /tmp/both.txt

# Redirect each to a different file
ls /tmp /nonexistent >/tmp/good.txt 2>/tmp/bad.txt
echo ""
echo "=== Separate files ==="
echo "stdout: $(head -1 /tmp/good.txt)"
echo "stderr: $(cat /tmp/bad.txt)"

# Discard output entirely with /dev/null
# This is common when you only care about the exit
# code of a command, not its output.
if ls /tmp >/dev/null 2>&1; then
    echo ""
    echo "=== Discard output ==="
    echo "/tmp exists (output discarded)"
fi
