#!/bin/sh
# Scripts become much more powerful when they write
# results to files. Writing files lets you generate
# configuration, keep logs, and save processed data
# for other programs to consume.
#
# Here are three common real-world patterns.

# Pattern 1: Generate a configuration file
# Instead of editing configs by hand, a script can
# build them from variables — useful for deployment.
hostname="web-01"
port="8080"
cat >/tmp/app.conf <<EOF
server_name=$hostname
listen_port=$port
max_connections=100
EOF
echo "=== Generated config ==="
cat /tmp/app.conf

# Pattern 2: Log script activity
# Writing a log file gives you a record of what
# happened when the script ran.
log="/tmp/deploy.log"
echo "[$(date)] Deploy started" >"$log"
echo "[$(date)] Building application" >>"$log"
echo "[$(date)] Deploy complete" >>"$log"
echo ""
echo "=== Log file ==="
cat "$log"

# Pattern 3: Save processed data for another tool
# Scripts often transform data and write it out for
# the next step in a pipeline.
cat >/tmp/raw.csv <<'EOF'
alice,admin
bob,user
carol,user
EOF
echo ""
echo "=== Extracted admins ==="
grep "admin" /tmp/raw.csv | while IFS=',' read -r name role; do
    echo "$name"
done | tee /tmp/admins.txt
