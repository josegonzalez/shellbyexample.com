#!/bin/bash
# To pull out part of a string by position, Bash offers
# `${var:offset:length}`. The offset counts from 0, so
# the first character is at position 0. Leave out the
# length to take everything to the end of the string.
#
# This is useful for fixed-format data, such as dates,
# IDs or codes where each part always sits at the same
# position. Note: substrings are a Bash feature and are
# not available in POSIX sh.

date="2026-12-17"
echo "Date:  $date"
echo "Year:  ${date:0:4}"
echo "Month: ${date:5:2}"
echo "Day:   ${date:8:2}"

# Leave out the length to take the rest of the string
text="Hello, World!"
echo "From position 7: ${text:7}"

# A negative offset counts from the end. The space before
# the minus sign is required: without it, `:-` would be
# read as the default-value operator, which we'll see
# later in this category.
echo "Last 6 chars:    ${text: -6}"
