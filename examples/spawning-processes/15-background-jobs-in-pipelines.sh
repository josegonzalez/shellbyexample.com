#!/bin/sh
# As shown in line-filters, each side of a pipe runs in a
# subshell. That includes a `while` loop reading from a
# pipe, so background jobs started inside the loop belong
# to that subshell, not to the main script.
#
# A `wait` after the pipeline can't see those jobs, and the
# script may move on before they finish. Group the loop
# and its `wait` with `{ }` so the `wait` runs in the same
# subshell as the jobs.

printf 'one\ntwo\nthree\n' | {
    while read -r item; do
        (
            sleep 1
            echo "Processed $item"
        ) &
    done
    wait
}
echo "All items processed"
