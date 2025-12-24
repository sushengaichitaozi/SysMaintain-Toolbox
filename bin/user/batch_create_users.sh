#!/bin/bash
# Batch Create Users Script
# Usage: ./batch_create_users.sh user_list_file

FILE=${1:-"users.txt"}

if [ ! -f "$FILE" ]; then
    echo "Error: User list file $FILE not found"
    echo "Format: username:password:group"
    exit 1
fi

if [ "$EUID" -ne 0 ]; then
    echo "Error: This script must be run as root"
    exit 1
fi

echo "=== Batch Create Users ==="
echo "Reading from: $FILE"
echo ""

while IFS=':' read -r username password group; do
    # Skip empty lines and comments
    [[ -z "$username" || "$username" =~ ^# ]] && continue

    # Check if user exists
    if id "$username" &>/dev/null; then
        echo "User $username already exists - skipping"
        continue
    fi

    # Create user
    if useradd -m -s /bin/bash "$username"; then
        echo "$username:$password" | chpasswd
        if [ -n "$group" ]; then
            usermod -aG "$group" "$username" 2>/dev/null || echo "Warning: Group $group not found"
        fi
        echo "Created user: $username"
    else
        echo "Failed to create user: $username"
    fi
done < "$FILE"

echo "Batch user creation completed"
