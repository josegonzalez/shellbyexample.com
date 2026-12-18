#!/bin/bash
# Background jobs normally stop when the terminal that
# started them closes, because the shell sends them a
# hangup signal (HUP). Two tools keep a job running:
#
# - `nohup command &` runs the command ignoring HUP, with
#   its output sent to a file
# - `disown` removes a running job from the shell's job
#   list, so the shell won't send it HUP
#
# `nohup` is a separate program available everywhere,
# while `disown` is a Bash feature. Interactive shells can
# also manage jobs with `jobs`, `fg`, `bg` and Ctrl+Z.

log=$(mktemp)
trap 'rm -f "$log"' EXIT

nohup echo "This would survive a hangup" >"$log" 2>&1 &
wait $!
echo "nohup job wrote: $(cat "$log")"

sleep 30 &
sleep_pid=$!
echo "Jobs before disown: $(jobs -p | wc -l)"
disown "$sleep_pid"
echo "Jobs after disown: $(jobs -p | wc -l)"

# A disowned job is no longer tracked, so stop it by PID
kill "$sleep_pid"
echo "Stopped disowned job"
