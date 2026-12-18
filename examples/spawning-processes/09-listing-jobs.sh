#!/bin/sh
# `jobs` lists the background jobs started by the current
# shell, and `jobs -p` prints only their PIDs, one per
# line. This is useful for counting running jobs or for
# stopping all of them at once.
#
# `jobs` only knows about the current shell's jobs. Inside
# a command substitution `$( )`, some shells run it in a
# subshell that has no jobs, so writing the list to a file
# is the portable approach.

sleep 5 &
sleep 5 &
sleep 5 &

jobs -p >/tmp/job-pids.txt
echo "Running jobs: $(wc -l </tmp/job-pids.txt)"

# Stop every job in the list, then wait for them to exit
# shellcheck disable=SC2046
kill $(cat /tmp/job-pids.txt)
wait
rm /tmp/job-pids.txt
echo "All jobs stopped"
