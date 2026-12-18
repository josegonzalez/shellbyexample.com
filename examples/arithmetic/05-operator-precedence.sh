#!/bin/sh
# Once an expression has more than one operator, order
# matters. Shell arithmetic follows the same rules as
# school math: `*`, `/` and `%` happen before `+` and
# `-`.

echo "2 + 3 * 4   = $((2 + 3 * 4))"

# Parentheses group parts of the expression so they are
# evaluated first.
echo "(2 + 3) * 4 = $(((2 + 3) * 4))"

# Operators with the same precedence are evaluated left
# to right. This matters for subtraction and division.
echo "20 - 5 - 3  = $((20 - 5 - 3))"
echo "20 - (5 - 3) = $((20 - (5 - 3)))"
echo "100 / 10 / 2 = $((100 / 10 / 2))"

# When in doubt, add parentheses. They cost nothing and
# make the intent clear to the next reader.
price=40
quantity=3
shipping=5
echo "Order total: $(((price * quantity) + shipping))"
