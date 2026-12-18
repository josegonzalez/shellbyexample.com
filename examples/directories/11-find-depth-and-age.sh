#!/bin/sh
# Searching a deep tree can return far more than you
# want. `-maxdepth` limits how far `find` descends:
# 1 means the starting directory's direct children.

mkdir -p /tmp/logs/archive/2024
touch /tmp/logs/app.log
touch /tmp/logs/archive/jan.log
touch /tmp/logs/archive/2024/dec.log

echo "All .log files:"
find /tmp/logs -name "*.log" | sort

echo "Top level only (-maxdepth 1):"
find /tmp/logs -maxdepth 1 -name "*.log" | sort

echo "Two levels (-maxdepth 2):"
find /tmp/logs -maxdepth 2 -name "*.log" | sort

# `-mtime` filters by modification time in days.
# `-mtime -1` means changed within the last day, and
# `-mtime +7` means older than a week. It's useful for
# finding fresh output, or stale files to clean up.
# All of these files were just created, so they all
# match `-mtime -1` and none match `-mtime +7`.
echo "Modified within the last day:"
find /tmp/logs -type f -mtime -1 | sort

echo "Older than a week:"
find /tmp/logs -type f -mtime +7 | sort
echo "  (none yet)"
