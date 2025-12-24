#!/bin/bash
# Login History Script
# Display user login history

USER=${1:-""}

echo "=== Login History Report ==="

if [ -n "$USER" ]; then
    echo "User: $USER"
    echo ""
    echo "Recent logins:"
    last "$USER" | head -10
    echo ""
    echo "Failed attempts:"
    sudo grep "$USER" /var/log/auth.log 2>/dev/null | grep -i "failed" | tail -5
else
    echo "All recent logins:"
    last | head -15
    echo ""
    echo "Currently logged in:"
    who
fi

echo ""
echo "System reboots:"
last reboot | head -5
