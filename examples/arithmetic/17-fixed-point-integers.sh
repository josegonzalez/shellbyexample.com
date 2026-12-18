#!/bin/sh
# Shell arithmetic has no decimals, but many values that
# look fractional can be stored as whole numbers in a
# smaller unit. Money is the classic case: keep prices in
# cents, do all the math in cents, and only split into
# dollars and cents when you print.

price_cents=1999   # $19.99
quantity=3
subtotal=$((price_cents * quantity))

# Add 8% tax, rounding to the nearest cent by adding
# half the divisor before dividing.
tax=$(((subtotal * 8 + 50) / 100))
total=$((subtotal + tax))

# Split into dollars and cents for display. A cents
# value below 10 needs a leading zero.
dollars=$((total / 100))
cents=$((total % 100))
if [ "$cents" -lt 10 ]; then
    cents="0$cents"
fi

echo "Subtotal (cents): $subtotal"
echo "Tax (cents):      $tax"
echo "Total: \$$dollars.$cents"

# The same idea works for other units, like storing
# durations in milliseconds or sizes in bytes.
