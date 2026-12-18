#!/bin/sh
# `xargs -P N` runs up to N commands at the same time. It
# gives the parallel loop from earlier a built-in job
# limit, without tracking PIDs yourself.
#
# Here each line starts its own `sh -c` script, and `-P 3`
# keeps three of them running at once, so six one-second
# tasks take about two seconds. Passing the item as an
# argument (`$1`) is safer than pasting `{}` into the
# script text. As with any parallel work, the output order
# is not guaranteed.

# shellcheck disable=SC2016
printf '1\n2\n3\n4\n5\n6\n' |
    xargs -P 3 -I {} sh -c 'sleep 1; echo "Task $1 done"' _ {}
echo "All tasks done"
