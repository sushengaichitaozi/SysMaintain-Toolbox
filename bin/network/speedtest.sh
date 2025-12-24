#!/bin/bash
# Network Speed Test Script
# Test download and upload speed

echo "=== Network Speed Test ==="
echo ""

# Check if speedtest-cli is available
if command -v speedtest-cli &> /dev/null; then
    speedtest-cli
elif command -v curl &> /dev/null; then
    echo "Testing download speed..."
    echo "Getting test file..."
    START=$(date +%s)
    curl -o /dev/null -s -w "Download: %{speed_download} bytes/sec\n" http://speedtest.tele2.net/10MB.zip 2>/dev/null || echo "Download test failed"

    echo ""
    echo "Testing upload speed..."
    echo "Note: Upload test requires external service"
    echo "Consider installing speedtest-cli for comprehensive testing"
else
    echo "Error: Neither speedtest-cli nor curl found"
    echo "Install speedtest-cli for accurate results"
fi

echo ""
echo "Basic connectivity test:"
ping -c 3 8.8.8.8 2>/dev/null | tail -2
