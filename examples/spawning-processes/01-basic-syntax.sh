#!/bin/sh
# Every command a script runs starts a new process.
# Normally the shell waits for that process to finish
# before moving on to the next line.
#
# Adding `&` to the end of a command runs it in the
# background instead: the shell starts the process and
# moves on right away. The special variable `$!` holds the
# process ID (PID) of the last background command, and
# `wait` pauses until background jobs have finished.

# Foreground: the shell waits for sleep to finish
echo "Starting a foreground sleep..."
sleep 1
echo "Foreground sleep finished"

# Background: the shell continues immediately
sleep 1 &
echo "Started a background sleep with PID $!"

# Pause until the background job is done
wait
echo "Background sleep finished"
