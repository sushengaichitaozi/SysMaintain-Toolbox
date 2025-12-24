#!/bin/bash
# Disk Usage Report Script
# Usage: ./disk_usage_report.sh [threshold]

THRESHOLD=${1:-80}

echo "=== Disk Usage Report ==="
echo "Threshold: ${THRESHOLD}%"
echo ""

df -h | awk -v thresh="$THRESHOLD" '
NR==1 {print}
NR>1 {
    gsub(/%/, "", $5)
    if ($5 >= thresh) {
        printf "\033[31m%s\033[0m\n", $0
    } else {
        print $0
    }
}'
