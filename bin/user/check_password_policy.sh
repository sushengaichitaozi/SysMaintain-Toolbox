#!/bin/bash
# Check Password Policy Script
# Verify password compliance

echo "=== Password Policy Compliance Check ==="
echo ""

# Check minimum password length
MIN_LEN=$(grep "^minlen" /etc/pam.d/common-password 2>/dev/null | grep -oP 'minlen=\K[0-9]+')
echo "Minimum password length: ${MIN_LEN:-"Not configured"}"

# Check password aging
echo ""
echo "Password aging policies:"
echo "Days before password change: $(grep PASS_MIN_DAYS /etc/login.defs 2>/dev/null | awk '{print $2}')"
echo "Days before password expires: $(grep PASS_MAX_DAYS /etc/login.defs 2>/dev/null | awk '{print $2}')"
echo "Days before warning: $(grep PASS_WARN_AGE /etc/login.defs 2>/dev/null | awk '{print $2}')"

# Check users with no password aging
echo ""
echo "Users without password aging:"
while IFS=: read -r username _ _ _ _ _ _; do
    chage -l "$username" 2>/dev/null | grep -q "Password expires.*never" && echo "  - $username"
done < /etc/passwd

# Check for users with empty passwords
echo ""
echo "Users with empty passwords:"
for user in $(cut -d: -f1 /etc/passwd); do
    if passwd -S "$user" 2>/dev/null | grep -q "NP"; then
        echo "  - $user"
    fi
done

echo ""
echo "Check completed"
