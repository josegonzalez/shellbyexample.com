#!/bin/sh
# Scripts often read settings that may not be set, such
# as an environment variable or an optional argument.
# Parameter expansion can supply a fallback without an
# `if` statement.
#
# `${var:-default}` expands to `default` when `var` is
# unset or empty, and leaves `var` itself alone.
# `${var:=default}` does the same but also assigns the
# default to `var`. All of these forms are POSIX.

unset color
echo "Color (:-): ${color:-blue}"
echo "Color after :- is still empty: '${color}'"

echo "Color (:=): ${color:=green}"
echo "Color after := is now set: '${color}'"

# `${var:+alternate}` is the opposite: it expands to
# `alternate` only when `var` has a value. This is handy
# for adding an optional flag.
verbose="yes"
echo "Flags: ls${verbose:+ -l}"
verbose=""
echo "Flags: ls${verbose:+ -l}"

# `${var:?message}` stops the script with an error when
# `var` is unset or empty. The check runs in a subshell
# here so this example can keep going.
unset output_dir
if ! (: "${output_dir:?must be set}") 2>/dev/null; then
    echo "output_dir is required but was not set"
fi
