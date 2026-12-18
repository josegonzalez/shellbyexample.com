#!/bin/bash
# Users type answers in any case: `yes`, `Yes`, `YES`.
# Converting input to one case first means you only have
# to check one spelling.
#
# Bash 4 and later can change case with parameter
# expansion. `^^` makes every character uppercase and
# `,,` makes every character lowercase. A single `^` or
# `,` changes only the first character. Note: these are
# Bash 4+ features and are not available in POSIX sh or
# the older Bash that ships with macOS.

word="hello World"
echo "Original:    $word"
echo "Uppercase:   ${word^^}"
echo "Lowercase:   ${word,,}"
echo "First upper: ${word^}"

# A practical case: accept an answer in any case
for answer in yes YES Yes no; do
    case "${answer,,}" in
        yes) echo "$answer -> confirmed" ;;
        *) echo "$answer -> cancelled" ;;
    esac
done
