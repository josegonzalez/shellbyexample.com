#!/bin/bash
# Every process has a unique process ID (PID). The shell
# provides a few variables for finding them:
#
# - `$$` is the PID of the script itself
# - `$!` is the PID of the last background command
# - `$BASHPID` is the PID of the current shell process
#
# Inside a subshell, `$$` still reports the script's PID,
# while `$BASHPID` reports the subshell's own PID. A
# command group runs in the current shell, so its PID
# doesn't change. `$BASHPID` is Bash-specific, while `$$`
# and `$!` work in any POSIX shell.

echo "Script PID: $$"
echo "Script BASHPID: $BASHPID"

{
    echo "Command group PID: $$"
    echo "Command group BASHPID: $BASHPID"
}

(
    echo "Subshell PID: $$"
    echo "Subshell BASHPID: $BASHPID"
)

sleep 1 &
echo "Background job PID: $!"
wait
