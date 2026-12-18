#!/bin/sh
# A pipeline `a | b | c` is another way of spawning
# processes: each command in it runs as its own process,
# all at the same time, with the output of one connected
# to the input of the next.
#
# Because the stages run at the same time, `b` can start
# working on the first lines from `a` before `a` has
# finished. The exit status of a pipeline is covered in
# the exit-codes example.

echo "First two fruits in sorted order:"
printf 'cherry\napple\nbanana\n' | sort | head -n 2

# `yes` prints a line forever, but `head` reads the first
# three lines as they arrive and exits. When `head` is
# gone, `yes` is stopped, so the pipeline still finishes.
echo "Three lines from an endless producer:"
yes "hello" | head -n 3
