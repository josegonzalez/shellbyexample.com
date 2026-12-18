#!/bin/bash
# Bash 5.1 added `$SRANDOM`, a stronger version of
# `$RANDOM`. Instead of a seeded formula, it reads from
# the system's random source (like `/dev/urandom`), and
# it returns a 32-bit number: 0 to 4294967295.
#
# Note: `$SRANDOM` needs Bash 5.1 or newer. On older
# versions it is just an unset variable and expands to
# nothing.

echo "SRANDOM: $SRANDOM"
echo "Another: $SRANDOM"

# The range formula works the same way as with `$RANDOM`
echo "1 to 1000000: $((SRANDOM % 1000000 + 1))"

# Unlike `$RANDOM`, it cannot be seeded: assigning to it
# has no effect, so the values never repeat on purpose
SRANDOM=42
echo "After SRANDOM=42: $SRANDOM $SRANDOM"

# Fall back to `$RANDOM` when `$SRANDOM` is unavailable
if [ -n "$SRANDOM" ]; then
    echo "Using SRANDOM: $SRANDOM"
else
    echo "Using RANDOM: $RANDOM"
fi
