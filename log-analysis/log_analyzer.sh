#!/bin/bash
# log_analyzer.sh - scans system logs for common patterns worth noticing
#
# Summarizes:
#   - Failed login attempts
#   - Service restarts/failures
#   - Disk / I/O related errors
#
# Works with either /var/log/auth.log (Debian/Ubuntu) or /var/log/secure (RHEL/Fedora),
# and /var/log/syslog or journalctl as available.

echo "===== Log Analysis Report ====="
echo "Generated: $(date)"
echo ""

# ---- Failed login attempts ----
echo "--- Failed Login Attempts ---"
if [ -f /var/log/auth.log ]; then
    grep -i "failed password" /var/log/auth.log 2>/dev/null | tail -n 10
elif [ -f /var/log/secure ]; then
    grep -i "failed password" /var/log/secure 2>/dev/null | tail -n 10
else
    echo "No auth log file found at expected locations."
fi
echo ""

# ---- Service restarts / failures (via journalctl, if systemd is present) ----
echo "--- Recent Service Failures ---"
if command -v journalctl > /dev/null 2>&1; then
    journalctl -p err -n 10 --no-pager 2>/dev/null
else
    echo "journalctl not available on this system."
fi
echo ""

# ---- Disk / I/O related errors ----
echo "--- Disk / I/O Errors ---"
if [ -f /var/log/syslog ]; then
    grep -iE "error|fail" /var/log/syslog 2>/dev/null | grep -iE "disk|i/o|ata|sda|nvme" | tail -n 10
elif command -v journalctl > /dev/null 2>&1; then
    journalctl -k --no-pager 2>/dev/null | grep -iE "error|fail" | grep -iE "disk|i/o|ata|sda|nvme" | tail -n 10
else
    echo "No syslog or journalctl available to check for disk errors."
fi

echo ""
echo "===== End of Report ====="
