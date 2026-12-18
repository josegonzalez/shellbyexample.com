#!/bin/sh
# The earlier examples each covered one piece. Together,
# width, alignment, precision and format reuse are enough
# to print a clean report.
#
# Storing the row format in a variable keeps the header
# and rows lined up, because both use the same widths.
# The format is a fixed string written by us, so passing
# it to `printf` is safe.

row='%-12s %5s %10s\n'
line='%-12.12s %5d %10.2f\n'

# shellcheck disable=SC2059
printf "$row" "Item" "Qty" "Price"
# shellcheck disable=SC2059
printf "$row" "------------" "-----" "----------"

# Format reuse prints every row from one call, three
# arguments at a time. `%-12.12s` cuts long names so they
# can't push the other columns out of line.
# shellcheck disable=SC2059
printf "$line" \
    "Notebook" 3 4.5 \
    "Pen" 12 1.25 \
    "Backpack" 1 39.99 \
    "Extra long item name" 2 7

# Totals are computed with integer arithmetic in cents,
# then printed with the same column widths.
total_cents=$((3 * 450 + 12 * 125 + 1 * 3999 + 2 * 700))
# shellcheck disable=SC2059
printf "$row" "------------" "-----" "----------"
printf '%-12s %5s %7d.%02d\n' "Total" "" \
    $((total_cents / 100)) $((total_cents % 100))
