#!/bin/sh
# For portable scripts, use `tr` to change case. `tr`
# translates characters: each character in the first set
# is replaced by the matching character in the second.
#
# The `[:lower:]` and `[:upper:]` classes cover every
# lowercase and uppercase letter, which is safer than
# writing out `a-z` and `A-Z`.

word="hello World"
echo "Original:  $word"
echo "Uppercase: $(echo "$word" | tr '[:lower:]' '[:upper:]')"
echo "Lowercase: $(echo "$word" | tr '[:upper:]' '[:lower:]')"

# The same yes/no check as the previous example, in
# POSIX sh
for answer in yes YES Yes no; do
    lower=$(echo "$answer" | tr '[:upper:]' '[:lower:]')
    case "$lower" in
        yes) echo "$answer -> confirmed" ;;
        *) echo "$answer -> cancelled" ;;
    esac
done
