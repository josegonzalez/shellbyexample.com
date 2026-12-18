#!/bin/sh
# Filters often add things up: total bytes, number of
# errors, and so on. But as shown in while-loops, each
# side of a pipe runs in a subshell, so a variable changed
# inside a piped loop is lost when the loop ends.

# The problem: the total is still 0 after the loop
echo "=== Piped loop ==="
total=0
printf '10\n20\n30\n' | while read -r n; do
    total=$((total + n))
done
echo "  Total after loop: $total"

# Fix 1: redirect input into the loop instead of piping
# it. Here the input is a here-document, but a file with
# `< file` works the same way. The loop runs in the
# current shell, so the total survives.
echo "=== Redirected loop ==="
total=0
while read -r n; do
    total=$((total + n))
done <<'EOF'
10
20
30
EOF
echo "  Total after loop: $total"

# Fix 2: when the input must come from a pipe, put the
# loop and the code that uses the total inside `{ }`.
# They all run in the same subshell, so the total is
# still there when it is printed.
echo "=== Grouped with the pipe ==="
printf '10\n20\n30\n' | {
    total=0
    while read -r n; do
        total=$((total + n))
    done
    echo "  Total inside group: $total"
}
