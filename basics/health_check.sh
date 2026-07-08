#!/bin/bash
# health_check.sh - shows basic system health info

echo "----- System Health Check -----"
echo "Date: $(date)"
echo ""

echo "Disk Usage:"
df -h /

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "CPU Load Average:"
uptime
