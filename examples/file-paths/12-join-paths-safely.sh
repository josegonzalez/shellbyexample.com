#!/bin/sh
# Joining two path components with a simple `$a/$b`
# can produce double slashes if one part already has
# a trailing or leading slash. A helper function
# trims these to produce clean paths.

join_path() {
    printf '%s/%s\n' "${1%/}" "${2#/}"
}

echo "=== Various input combinations ==="
echo "normal:    $(join_path "/home/user" "documents")"
echo "trailing:  $(join_path "/home/user/" "documents")"
echo "leading:   $(join_path "/home/user" "/documents")"
echo "both:      $(join_path "/home/user/" "/documents")"
