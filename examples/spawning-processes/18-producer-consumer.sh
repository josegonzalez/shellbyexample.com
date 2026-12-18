#!/bin/sh
# Named pipes are useful when one process produces data
# over time and another consumes it as it arrives. Here
# the producer writes an item every half second, and the
# consumer handles each one as soon as it shows up,
# without waiting for the producer to finish.

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
fifo="$dir/queue"
mkfifo "$fifo"

# Producer
(
    for i in 1 2 3; do
        echo "item$i"
        sleep 0.5
    done
) >"$fifo" &
producer=$!

# Consumer
while read -r item; do
    echo "Consumed: $item"
done <"$fifo"

wait "$producer"
echo "Producer finished"
