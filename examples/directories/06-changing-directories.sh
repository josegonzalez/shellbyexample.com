#!/bin/sh
# `cd` changes the shell's current directory. Every
# command after it runs from the new location, and
# relative paths resolve against it. Because so much
# depends on it, always handle a failed `cd`: if it
# fails and the script keeps going, later commands run
# in the wrong place.

mkdir -p /tmp/app/logs

echo "Starting in: $PWD"

cd /tmp/app || exit 1
echo "After cd: $PWD"

# Relative paths now resolve from /tmp/app
echo "ls with no path:"
ls

# The shell remembers the previous directory in
# `$OLDPWD`, and `cd -` switches back to it. `cd -`
# also prints the directory it moves to, so silence it
# when you don't need that.
echo "OLDPWD: $OLDPWD"
cd - >/dev/null || exit 1
echo "After cd -: $PWD"

# A failed `cd` leaves you where you were
if ! cd /tmp/does-not-exist 2>/dev/null; then
    echo "cd failed, still in: $PWD"
fi

# `cd` with no argument goes to your home directory,
# `$HOME`. The `~` shorthand means the same thing, but
# the shell only expands it when it's unquoted.
echo "HOME: $HOME"
echo "Unquoted:" ~
echo "Quoted: ~"
cd || exit 1
echo "After plain cd: $PWD"
