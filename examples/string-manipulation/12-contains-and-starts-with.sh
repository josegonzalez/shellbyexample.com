#!/bin/sh
# Checking whether a string contains, starts with or ends
# with some text is one of the most common string tests.
# POSIX `test` has no operator for it, but a `case`
# statement with glob patterns does the job in any shell.
#
# `*` matches any text, so `*"$text"*` means "anything,
# then the text, then anything". Quoting the variable
# makes its value match literally, even if it contains
# characters like `*`.

sentence="The quick brown fox"
echo "Sentence: $sentence"

for word in quick The fox slow; do
    case "$sentence" in
        "$word"*) echo "  starts with '$word'" ;;
        *"$word") echo "  ends with '$word'" ;;
        *"$word"*) echo "  contains '$word'" ;;
        *) echo "  does not contain '$word'" ;;
    esac
done
