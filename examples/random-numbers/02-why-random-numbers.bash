#!/bin/bash
# Why would a script need random numbers? Most scripts
# should behave the same way every time, but a few jobs
# need variety:
#
# - Making a choice, like a coin flip or picking an item
# - Spreading out retries, so many scripts that failed at
#   the same moment don't all retry at the same moment
# - Naming things that should not collide
# - Generating sample data for testing
#
# Each case below uses `$RANDOM` from the previous
# example. The `%` math that keeps numbers in a range is
# explained in the next example.

# Making a choice
if [ $((RANDOM % 2)) -eq 0 ]; then
    echo "Coin flip: heads"
else
    echo "Coin flip: tails"
fi

# Spreading out retries: wait between 0.1 and 0.9 seconds
delay="0.$((RANDOM % 9 + 1))"
echo "Retrying in $delay seconds..."
sleep "$delay"
echo "Retried"

# Naming things: a quick unique-ish suffix. For real
# temporary files, prefer mktemp (see temporary-files).
report="/tmp/report-$RANDOM.txt"
echo "Report name: $report"

# Sample data: five test scores between 60 and 100
echo "Sample scores:"
for student in Ana Ben Cy Dee Eli; do
    echo "  $student: $((RANDOM % 41 + 60))"
done
