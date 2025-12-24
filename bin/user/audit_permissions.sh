#!/bin/bash
# Audit Permissions Script
# Check for suspicious file permissions

DIR=${1:-"/etc"}

echo "=== Permission Audit Report ==="
echo "Scanning: $DIR"
echo ""

# Find world-writable files
echo "World-writable files:"
find "$DIR" -type f -perm -002 -exec ls -l {} \; 2>/dev/null | head -10
echo ""

# Find SUID/SGID files
echo "SUID/SGID files:"
find "$DIR" -type f \( -perm -4000 -o -perm -2000 \) -exec ls -l {} \; 2>/dev/null | head -10
echo ""

# Find files owned by non-existent users
echo "Files owned by non-existent users:"
find "$DIR" -nouser -exec ls -l {} \; 2>/dev/null | head -10
echo ""

echo "Audit completed"
