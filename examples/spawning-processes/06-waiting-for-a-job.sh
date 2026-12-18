#!/bin/sh
# Passing a PID to `wait` waits for that one job. Its exit
# status is the exit status of the job, so you can check
# whether a background task succeeded the same way you
# check any other command.
#
# Save `$!` in a variable right after starting each job,
# because the next background command overwrites it.

# A job that succeeds
sleep 1 &
good_pid=$!

# A job that fails with exit status 3
(
    sleep 1
    exit 3
) &
bad_pid=$!

wait "$good_pid"
echo "First job exited with status: $?"

wait "$bad_pid"
status=$?
if [ "$status" -ne 0 ]; then
    echo "Second job failed with status: $status"
fi
