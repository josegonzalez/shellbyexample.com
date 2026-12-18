#!/bin/sh
# Background jobs keep running when the script that
# started them exits early, for example after an error or
# Ctrl+C. Saving each job's PID and stopping them from an
# EXIT trap, as covered in traps, makes sure nothing is
# left behind.

pids=""

# shellcheck disable=SC2329
cleanup() {
    echo "Stopping background jobs"
    # shellcheck disable=SC2086
    kill $pids 2>/dev/null
    wait
    echo "Cleanup complete"
}
trap cleanup EXIT

for i in 1 2 3; do
    sleep 30 &
    pids="$pids $!"
    echo "Started long-running job $i"
done

echo "Exiting early..."
exit 0
