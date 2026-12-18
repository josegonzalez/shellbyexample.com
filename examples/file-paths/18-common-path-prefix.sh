#!/bin/sh
# Finding the longest common prefix of two paths is
# useful for determining shared parent directories.
# The `sed` command with backreferences can extract
# the common leading substring.

common_prefix() {
    sed -e 'N;s/^\(.*\).*\n\1.*$/\1/' <<EOF
$1
$2
EOF
}

echo "=== Common prefixes ==="
echo "/home/user/docs + /home/user/pics:"
echo "  $(common_prefix "/home/user/docs" "/home/user/pics")"

echo ""
echo "/var/log/app + /var/log/system:"
echo "  $(common_prefix "/var/log/app" "/var/log/system")"

echo ""
echo "/tmp/a + /home/b:"
echo "  $(common_prefix "/tmp/a" "/home/b")"
