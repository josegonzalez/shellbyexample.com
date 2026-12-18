#!/bin/sh
# To compare the output of two commands with `diff`, both
# outputs need to exist at the same time. `diff` reads
# files, so save each output to its own temp file and
# compare those.
#
# Here we check which packages changed between two lists.
# `sort` puts both lists in the same order, then `diff`
# shows lines removed (`-`) and added (`+`). `diff` exits
# with 1 when the files differ, so `|| true` keeps that
# from looking like a failure.
#
# Bash can skip the temp files with process substitution,
# covered later in the spawning-processes example.

before=$(mktemp)
after=$(mktemp)
trap 'rm -f "$before" "$after"' EXIT

sort >"$before" <<'EOF'
curl
bash
git
EOF

sort >"$after" <<'EOF'
git
bash
jq
EOF

echo "Package changes:"
diff "$before" "$after" || true
