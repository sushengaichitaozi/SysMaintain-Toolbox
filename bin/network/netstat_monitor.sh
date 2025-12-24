#!/bin/bash
# Netstat Monitor Script
# Monitor network connections

INTERVAL=${1:-5}
COUNT=${2:-10}

echo "=== Network Connection Monitor ==="
echo "Interval: ${INTERVAL}s, Count: ${COUNT}"
echo ""

for ((i=1; i<=COUNT; i++)); do
    echo "--- Snapshot $i/$(date +%H:%M:%S) ---"
    echo "Active connections:"
    netstat -an | grep ESTABLISHED | wc -l
    echo ""
    echo "Listening ports:"
    netstat -tuln | grep LISTEN | awk '{print $4}' | sort -u
    echo ""
    sleep "$INTERVAL"
done
