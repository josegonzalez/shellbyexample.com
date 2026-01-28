#!/bin/sh
# Extracting a file's extension seems simple, but edge
# cases like files with no extension or double extensions
# (e.g., `.tar.gz`) require careful handling.

get_extension() {
    case "$1" in
        *.*) echo "${1##*.}" ;;
        *)   echo "" ;;
    esac
}

echo "=== Single extensions ==="
echo "report.txt  -> $(get_extension "report.txt")"
echo "image.png   -> $(get_extension "image.png")"
echo "noext       -> '$(get_extension "noext")'"

# For double extensions, ${##*.} returns only the last
# part. You can use two expansions to get both.
echo ""
echo "=== Double extensions ==="
file="archive.tar.gz"
echo "$file last ext:  $(get_extension "$file")"

# To get the full double extension, strip the base name
# before the first dot.
name="${file%%.*}"
full_ext="${file#"$name".}"
echo "$file full ext:  $full_ext"
