#!/bin/sh
# Why run commands in the background? Many tasks spend
# most of their time waiting: on a disk, on the network,
# or on another program. Running them one after another
# adds all of that waiting together. Running them in the
# background lets the waits overlap.
#
# Here three tasks that each take one second run first in
# sequence and then in parallel. In sequence, each task
# finishes before the next starts, taking about three
# seconds. In parallel, all three start at once and the
# whole batch takes about one second.

task() {
    echo "  Start $1"
    sleep 1
    echo "  Finish $1"
}

echo "=== Sequential ==="
task A
task B
task C

echo "=== Parallel ==="
# The short pauses only keep the start messages in order
task A &
sleep 0.1
task B &
sleep 0.1
task C &
wait
