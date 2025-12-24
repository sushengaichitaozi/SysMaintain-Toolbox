#!/bin/bash
# FSCK Wrapper Script
# Safe filesystem check wrapper

DEVICE=${1:-"/dev/sda1"}

if [ "$EUID" -ne 0 ]; then
    echo "Error: This script must be run as root"
    exit 1
fi

echo "=== Filesystem Check Wrapper ==="
echo "Device: $DEVICE"
echo ""

# Check if device exists
if [ ! -b "$DEVICE" ]; then
    echo "Error: Device $DEVICE not found"
    exit 1
fi

# Check if mounted
if mount | grep -q "$DEVICE"; then
    echo "Warning: Device is mounted. Unmounting..."
    umount "$DEVICE" || {
        echo "Error: Cannot unmount $DEVICE"
        exit 1
    }
fi

echo "Running fsck on $DEVICE..."
fsck -y "$DEVICE"

echo "Filesystem check completed"
