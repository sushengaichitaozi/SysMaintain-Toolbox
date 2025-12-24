#!/bin/bash
# Batch Delete Users Script
# Usage: ./batch_delete_users.sh user_list_file

FILE=${1:-"users.txt"}

if [ ! -f "$FILE" ]; then
    echo "Error: User list file $FILE not found"
    echo "Format: username (one per line)"
    exit 1
fi

if [ "$EUID" -ne 0 ]; then
    echo "Error: This script must be run as root"
    exit 1
fi

echo "=== Batch Delete Users ==="
echo "Reading from: $FILE"
echo ""

while read -r username; do
    # Skip empty lines and comments
    [[ -z "$username" || "$username" =~ ^# ]] && continue

    # Check if user exists
    if ! id "$username" &>/dev/null; then
        echo "User $username does not exist - skipping"
        continue
    fi

    # Delete user
    if userdel -r "$username" 2>/dev/null; then
        echo "Deleted user: $username"
    else
        echo "Failed to delete user: $username"
    fi
done < "$FILE"

echo "Batch user deletion completed"
