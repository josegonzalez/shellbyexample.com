#!/bin/bash
# `coproc` starts a background job with two pipes attached:
# one to send it input and one to read its output. This
# allows two-way communication with a long-running helper
# program, without creating named pipes yourself.
#
# `coproc NAME { command; }` creates an array `NAME`, where
# `${NAME[1]}` writes to the command's input and
# `${NAME[0]}` reads its output, and sets `NAME_PID` to the
# job's PID. `coproc` is a Bash feature.

# Start the calculator `bc` as a coprocess
coproc calc { bc -l; }
# shellcheck disable=SC2154
calc_pid=$calc_PID

for expr in "2 + 3" "10 / 4" "2 ^ 10"; do
    # Send a calculation, then read the answer
    echo "$expr" >&"${calc[1]}"
    read -r result <&"${calc[0]}"
    echo "$expr = $result"
done

# Close the input so bc sees end-of-file and exits. There
# must be no space between `}` and the redirection.
# shellcheck disable=SC1083
exec {calc[1]}>&-
wait "$calc_pid"
echo "Calculator exited"
