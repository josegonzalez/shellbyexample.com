#!/bin/sh
# `exec command` replaces the current shell with the
# command instead of starting a child process. The command
# takes over the shell's PID, and nothing after `exec`
# runs because the shell is gone.
#
# This is common at the end of wrapper scripts that set up
# the environment and then hand off to the real program,
# so no extra shell process is left waiting around.
#
# Here `exec` runs inside a subshell so the rest of the
# example can continue afterwards.

(
    echo "Wrapper: setting up the environment"
    GREETING="Hello"
    export GREETING
    # shellcheck disable=SC2016
    exec sh -c 'echo "Program: $GREETING from the replacement process"'
    echo "This line never runs"
)
echo "Back in the main script"
