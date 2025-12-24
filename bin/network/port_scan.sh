#!/bin/bash
# Port Scan Script
# Scan for open ports on a host

HOST=${1:-"localhost"}
PORTS=${2:-"22,80,443,3306,5432,8080"}

echo "=== Port Scan ==="
echo "Target: $HOST"
echo "Ports: $PORTS"
echo ""

IFS=',' read -ra PORT_ARRAY <<< "$PORTS"

for port in "${PORT_ARRAY[@]}"; do
    if timeout 1 bash -c "echo >/dev/tcp/$HOST/$port" 2>/dev/null; then
        echo "Port $port: OPEN"
    else
        echo "Port $port: CLOSED"
    fi
done

echo ""
echo "Scan completed"
