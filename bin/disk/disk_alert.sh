#!/bin/bash
# Disk Alert Script
# Sends alert when disk usage exceeds threshold

THRESHOLD=${1:-90}
EMAIL=${2:-"admin@localhost"}

CURRENT_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

if [ "$CURRENT_USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${CURRENT_USAGE}% (threshold: ${THRESHOLD}%)" | \
    mail -s "Disk Space Alert" "$EMAIL"
    echo "Alert sent: Disk usage at ${CURRENT_USAGE}%"
else
    echo "OK: Disk usage at ${CURRENT_USAGE}% (below threshold ${THRESHOLD}%)"
fi
