#!/bin/bash
# Starting one job per item works for a handful of items,
# but launching hundreds at once can overload a machine.
# Bash's `wait -n` waits for the next job to finish, which
# lets a script keep a fixed number of jobs running.
#
# Like `wait "$pid"`, the exit status of `wait -n` is the
# exit status of the job that finished. `wait -n` is a
# Bash feature and is not available in POSIX sh.

max_jobs=2
running=0

for i in 1 2 3 4 5; do
    # At the limit: wait for one job to finish first
    if [ "$running" -ge "$max_jobs" ]; then
        wait -n
        running=$((running - 1))
    fi

    (
        sleep 1
        echo "  Job $i done"
    ) &
    running=$((running + 1))
    echo "Started job $i"
done

wait
echo "All jobs done"
