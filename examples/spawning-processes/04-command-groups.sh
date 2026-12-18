#!/bin/sh
# Curly braces `{ }` also group commands, but unlike the
# parentheses in the previous example, a group runs in the
# current shell. No new process is created, so changes to
# variables and the working directory are still in effect
# afterwards.
#
# Groups are useful for treating several commands as one,
# for example to redirect all of their output at once.
# Note that the closing `}` must come after a newline or
# a `;`.

cd / || exit 1
name="parent"

{
    cd /tmp || exit 1
    name="group"
    echo "Inside group: dir=$(pwd) name=$name"
}

echo "After group:  dir=$(pwd) name=$name"

# Redirect the output of every command in the group
{
    echo "first line"
    echo "second line"
} >/tmp/group-output.txt
echo "Lines written: $(wc -l </tmp/group-output.txt)"
rm /tmp/group-output.txt
