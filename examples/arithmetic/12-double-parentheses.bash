#!/bin/bash
# Bash has an arithmetic command, `(( ))`, without the
# leading `$`. Where `$(( ))` produces a value, `(( ))`
# just runs the expression, so it is a shorter way to
# update variables. The POSIX equivalent is
# `x=$((x + 1))`.

count=0
((count += 5))
echo "After += 5: $count"
((count *= 2))
echo "After *= 2: $count"

# `++` and `--` add or subtract one. They are Bash
# features and don't work in POSIX sh.
((count++))
echo "After ++: $count"
((count--))
echo "After --: $count"

# Placement matters when you use the value in the same
# expression. `n++` returns the old value then
# increments, and `++n` increments first.
n=5
echo "n++ returns $((n++)), then n is $n"
n=5
echo "++n returns $((++n)), then n is $n"

# Bash also has `**` for exponents, which POSIX lacks.
echo "2 ** 10 = $((2 ** 10))"

# A comma separates several expressions in one `(( ))`,
# and later ones can use values set by earlier ones.
((area = 12 * 8, perimeter = 2 * (12 + 8)))
echo "Area: $area, perimeter: $perimeter"
