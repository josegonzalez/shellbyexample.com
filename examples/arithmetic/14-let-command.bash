#!/bin/bash
# `let` is an older Bash command that evaluates
# arithmetic, just like `(( ))`. You will see it in
# older scripts, so it helps to recognize it.

# shellcheck disable=SC2219
let "total = 5 + 3"
echo "let total: $total"

x=5
# shellcheck disable=SC2219
let "x++"
echo "let x++: $x"

# `let` takes each argument as a separate expression,
# so it can do several at once.
# shellcheck disable=SC2219
let "a = 2" "b = a * 10"
echo "let a and b: $a, $b"

# The quotes matter. Without them, spaces split the
# expression into separate arguments, and characters
# like `*` or `<` mean something to the shell.
# `(( ))` doesn't need quotes, which is why it is
# usually preferred today.
((y = x * 2))
echo "(( )) y: $y"
