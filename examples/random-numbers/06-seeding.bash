#!/bin/bash
# `$RANDOM` is not truly random. It comes from a formula
# that starts at a "seed" value and produces the same
# sequence every time it starts from that seed. Bash
# picks a different seed each run, which is why the
# numbers look unpredictable.
#
# Assigning a number to `RANDOM` sets the seed yourself.
# That makes the sequence repeatable, which is useful for
# tests or for reproducing a run that went wrong.
#
# The POSIX equivalent is `srand(42)` in awk, shown in
# the awk example earlier.

RANDOM=42
echo "Seed 42: $RANDOM $RANDOM $RANDOM"

# Same seed, same sequence
RANDOM=42
echo "Seed 42: $RANDOM $RANDOM $RANDOM"

# A different seed gives a different sequence
RANDOM=7
echo "Seed 7:  $RANDOM $RANDOM $RANDOM"

# A common pattern: use a seed from the environment if
# one was given, and otherwise pick one and print it so
# the run can be repeated later with SEED=<value>.
seed=${SEED:-$$}
RANDOM=$seed
echo "Using seed $seed: $RANDOM $RANDOM $RANDOM"

# Note: the sequence for a seed can change between Bash
# versions, so don't depend on exact values across
# machines.
