#!/bin/sh
# When a long pipeline gives the wrong answer, you need to
# see what one of its middle stages is producing. As
# covered in writing-files, `tee` copies its input to a
# file and also passes it on unchanged, so you can drop it
# between any two stages without changing the result.

cat >/tmp/words.txt <<'EOF'
Apple
banana
apple
Banana
cherry
EOF

# Save what `tr` produces before `sort` and `uniq` see it
echo "=== Pipeline result ==="
tr '[:upper:]' '[:lower:]' </tmp/words.txt |
    tee /tmp/stage-lowercase.txt |
    sort |
    uniq -c

# Now inspect the saved stage on its own
echo "=== After the tr stage ==="
cat /tmp/stage-lowercase.txt

rm /tmp/words.txt /tmp/stage-lowercase.txt
