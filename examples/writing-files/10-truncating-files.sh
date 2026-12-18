#!/bin/sh
# Truncating empties a file without deleting it. This
# is useful for clearing log files while keeping the
# file handle and permissions intact.

# Create a file with some content
echo "Some content here" >/tmp/truncate.txt
echo "=== Before truncate ==="
echo "size: $(wc -c </tmp/truncate.txt) bytes"

# Truncate with : > (the colon is a no-op command)
: >/tmp/truncate.txt
echo ""
echo "=== After truncate ==="
echo "size: $(wc -c </tmp/truncate.txt) bytes"

# You can also truncate with just > (no command)
echo "More content" >/tmp/truncate.txt
>/tmp/truncate.txt
echo ""
echo "=== After bare > ==="
echo "size: $(wc -c </tmp/truncate.txt) bytes"
