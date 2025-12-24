#!/bin/bash
# Firewall Manager Script
# Manage iptables rules

ACTION=${1:-"status"}
PORT=${2:-""}

if [ "$EUID" -ne 0 ]; then
    echo "Error: This script must be run as root"
    exit 1
fi

echo "=== Firewall Manager ==="
echo "Action: $ACTION"
echo ""

case "$ACTION" in
    status)
        echo "Current iptables rules:"
        iptables -L -n --line-numbers
        ;;
    allow)
        if [ -z "$PORT" ]; then
            echo "Error: Port required for allow action"
            echo "Usage: $0 allow <port>"
            exit 1
        fi
        echo "Allowing port $PORT..."
        iptables -A INPUT -p tcp --dport "$PORT" -j ACCEPT
        echo "Rule added"
        iptables -L -n --line-numbers | grep "$PORT"
        ;;
    deny)
        if [ -z "$PORT" ]; then
            echo "Error: Port required for deny action"
            echo "Usage: $0 deny <port>"
            exit 1
        fi
        echo "Denying port $PORT..."
        iptables -A INPUT -p tcp --dport "$PORT" -j DROP
        echo "Rule added"
        iptables -L -n --line-numbers | grep "$PORT"
        ;;
    reset)
        echo "Resetting iptables..."
        iptables -F
        iptables -X
        echo "Firewall reset complete"
        ;;
    *)
        echo "Usage: $0 {status|allow|deny|reset} [port]"
        echo "  status - Show current rules"
        echo "  allow <port> - Allow traffic on port"
        echo "  deny <port> - Deny traffic on port"
        echo "  reset - Clear all rules"
        exit 1
        ;;
esac
