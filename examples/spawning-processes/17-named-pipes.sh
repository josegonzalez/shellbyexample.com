#!/bin/sh
# A named pipe, or FIFO, is a special file that connects a
# writer to a reader like `|` does, but with a name on the
# filesystem. `mkfifo` creates one.
#
# Unlike the temp file in the previous example, data in a
# named pipe is never stored: the writer blocks until a
# reader opens the pipe, and each line is gone once read.
# This lets two processes talk even when they aren't
# started in the same pipeline.

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
fifo="$dir/pipe"
mkfifo "$fifo"

# Writer: blocks until something reads from the pipe
echo "Hello from the background job" >"$fifo" &

# Reader
message=$(cat "$fifo")
echo "Received: $message"
wait
