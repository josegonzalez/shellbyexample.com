#!/bin/sh
# `tee` writes its input to both a file and stdout
# at the same time. This is useful when you want to
# save output while still seeing it on screen.

# Basic tee — output appears on screen and in the file
echo "=== Basic tee ==="
echo "Hello from tee" | tee /tmp/tee.txt

# Append mode with tee -a
echo "Another line" | tee -a /tmp/tee.txt >/dev/null
echo ""
echo "=== After tee -a ==="
cat /tmp/tee.txt

# Write to multiple files at once
echo "Shared content" | tee /tmp/copy1.txt /tmp/copy2.txt >/dev/null
echo ""
echo "=== Multiple files ==="
echo "copy1: $(cat /tmp/copy1.txt)"
echo "copy2: $(cat /tmp/copy2.txt)"

# tee is often used mid-pipeline to save intermediate
# results while passing data along.
seq 1 5 | tee /tmp/all.txt | grep -v 3 >/tmp/filtered.txt
echo ""
echo "=== Pipeline with tee ==="
echo "all: $(cat /tmp/all.txt | tr '\n' ' ')"
echo "filtered: $(cat /tmp/filtered.txt | tr '\n' ' ')"
