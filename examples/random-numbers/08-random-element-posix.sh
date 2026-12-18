#!/bin/sh
# POSIX sh has no arrays, but the positional parameters
# (`$1`, `$2`, ...) work as a single list. To pick a
# random item, `shift` away a random number of items and
# take whatever is left in `$1`.
#
# A function has its own positional parameters, so doing
# this inside one leaves the script's arguments alone.
# The random number comes from `/dev/urandom`, as in the
# earlier example.

pick() {
    value=$(od -An -N2 -tu2 /dev/urandom | tr -d ' ')
    shift $((value % $#))
    echo "$1"
}

echo "Random fruit: $(pick apple banana cherry date elderberry)"
echo "Random color: $(pick red green blue)"

# `set --` replaces the script's own positional
# parameters, which is handy for building a list first
set -- north south east west
echo "Random direction: $(pick "$@")"

# To pick a random line from a file, let awk read every
# line into its own array, then print one at the end.
# `NR` is the number of lines read.
cat >/tmp/quotes.txt <<'EOF'
Simple is better than complex.
Make it work, make it right, make it fast.
Premature optimization is the root of all evil.
EOF

awk 'BEGIN { srand() }
     { lines[NR] = $0 }
     END { print "Random quote:", lines[int(rand() * NR) + 1] }' /tmp/quotes.txt

rm /tmp/quotes.txt
