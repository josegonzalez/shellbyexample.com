#!/bin/sh
# A temp directory makes a good scratch workspace for a
# job with several steps. Each step writes its result to
# a file in the workspace, a final step combines them, and
# the trap removes the whole workspace on exit.

workdir=$(mktemp -d /tmp/report.XXXXXX)
trap 'rm -rf "$workdir"' EXIT

# Each step saves its own result
echo "users: 42" >"$workdir/step1-users"
echo "orders: 17" >"$workdir/step2-orders"
echo "errors: 0" >"$workdir/step3-errors"

# Combine them. The glob expands in sorted order, so the
# steps stay in sequence.
echo "Report built in $workdir:"
cat "$workdir"/*
