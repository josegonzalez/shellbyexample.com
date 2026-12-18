#!/bin/sh
# Sometimes a script needs to know whether a process is
# still alive without waiting for it, for example when
# checking on a long-running server whose PID was saved
# to a file earlier.
#
# `kill -0` doesn't send a signal at all. It only checks
# that the process exists and that we are allowed to
# signal it, so its exit status answers "is it running?".

sleep 1 &
pid=$!

if kill -0 "$pid" 2>/dev/null; then
    echo "Process $pid is running"
fi

wait "$pid"

if kill -0 "$pid" 2>/dev/null; then
    echo "Process $pid is still running"
else
    echo "Process $pid has exited"
fi
