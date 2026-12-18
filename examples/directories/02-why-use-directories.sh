#!/bin/sh
# Why work with directories? As soon as a script writes
# more than one file, it needs somewhere to put them.
# Grouping related files under one directory keeps them
# organized, makes them easy to find, and lets you clean
# everything up in one step.
#
# Here a report script sets up a workspace with separate
# places for its input, output, and logs.

workspace=/tmp/report

mkdir "$workspace"
mkdir "$workspace/input" "$workspace/output" "$workspace/logs"

echo "alice,42" >"$workspace/input/data.csv"
echo "Total: 42" >"$workspace/output/summary.txt"
echo "report started" >"$workspace/logs/run.log"

# Everything the script produced lives under one path.
# `ls -R` lists a directory and all of its
# subdirectories.
echo "Workspace layout:"
ls -R "$workspace"
