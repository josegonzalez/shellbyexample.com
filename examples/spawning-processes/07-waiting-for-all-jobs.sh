#!/bin/sh
# Calling `wait` with no arguments waits for every
# background job the shell has started. This is the usual
# way to kick off a batch of work and then pause until all
# of it is done.
#
# A background job doesn't have to be a single command.
# Putting a subshell in the background with `( ... ) &`
# runs several commands as one job, with its own PID.

echo "Starting jobs..."

(
    sleep 1
    echo "  Download finished"
) &

(
    sleep 2
    echo "  Build finished"
) &

sleep 1 &

echo "Waiting for all jobs..."
wait
echo "All jobs finished"
