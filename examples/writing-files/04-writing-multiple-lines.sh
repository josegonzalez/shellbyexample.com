#!/bin/sh
# Here-documents are the easiest way to write multiple
# lines to a file. They were covered in the
# here-documents section — here we focus on their use
# for file writing specifically.
#
# Use a quoted delimiter (<<'EOF') to write literal
# text. Use an unquoted delimiter (<<EOF) when you
# need variable expansion.

# Literal text — no expansion
cat >/tmp/literal.txt <<'EOF'
$HOME is not expanded here
$(date) is not run either
Just plain text
EOF
echo "=== Quoted delimiter (literal) ==="
cat /tmp/literal.txt

# With variable expansion
user="alice"
cat >/tmp/expanded.txt <<EOF
Hello, $user
Your home is $HOME
EOF
echo ""
echo "=== Unquoted delimiter (expanded) ==="
cat /tmp/expanded.txt

# Here-documents work with any command that reads
# stdin, not just cat. For example, tee:
tee /tmp/tee-heredoc.txt <<'EOF' >/dev/null
Written via tee
with a here-document
EOF
echo ""
echo "=== Via tee ==="
cat /tmp/tee-heredoc.txt
